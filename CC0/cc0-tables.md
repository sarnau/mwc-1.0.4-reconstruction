# CC0.PRG static tables

Mark Williams C for the Atari ST 1.0.4, pass 0 (the parser / front end).
Build stamp at DATA 0x00A75E: `/usr/src/c/m68000/st/n0/cc0  1986/6/23 22:53`.

Segments: TEXT `0x000000-0x00A24A` (41 546) · DATA `0x00A24A-0x00BCF2` (6 824)
· BSS `0x00BCF2-0x00D3BA` (5 832). File offset = 28 + TEXT address.

Every table below was found by **reading the code that indexes it**. For each
one the "how the count was established" column names the actual instruction,
because that is the only thing that makes the count trustworthy — see the
first entry in `../BRIEF.md`'s list of mistakes.

Confidence: `[V]` read instruction by instruction · `[S]` control flow
verified, code paraphrased · `[I]` identified, not transcribed.

---

## 0. Summary

| Address | Entry | Count | What | Conf |
|---|---|---|---|---|
| 0x00A24A | long | 14 | jump table, unused-identifier class names | [V] |
| 0x00A282 | long | 11 | jump table, debug-record class dispatch | [I] |
| 0x00A2AE | long | 3 | jump table, `tlist->t_kind` in the decl checker | [I] |
| 0x00A2BA | 6 B | 10 | search switch, "missing *token*" | [V] |
| 0x00A2F6 | 6 B | 7 | search switch, postfix operators | [S] |
| 0x00A320 | 6 B | 15 | search switch, primary/unary expression | [S] |
| 0x00A37A | long | 23 | jump table, operators whose result type is special | [V] |
| 0x00A3D6 | long | 19 | jump table, symbol class → leaf node kind | [V] |
| 0x00A422 | 6 B | 10 | search switch, leaf-node writer | [S] |
| 0x00A45E | long | 45 | jump table, the constant folder | [V] |
| 0x00A512 | 6 B | 20 | search switch, declaration specifiers | [S] |
| 0x00A58A | 6 B | 17 | search switch, the lexer's character dispatch | [S] |
| 0x00A5F0 | 6 B | 17 | search switch, `\`-escape letters | [S] |
| 0x00A656 | 6 B | 16 | search switch, the statement keyword dispatch | [S] |
| 0x00A6B6 | 6 B | 4 | search switch, cc0's own `%`-conversions | [S] |
| **0x00A7CC** | word | 20 | **`sizetab[]`** — byte size of each type code | [V] |
| **0x00A7F2** | byte | 19 | **`wiretype[]`** — cc0 type → cc3 `sizecode[]` | [V] |
| 0x00A948 | 6 B | 32+1 | keyword table — decoded in `cc0tok.h` | [V] |
| 0x00AB5C | byte | ~40 | byte table in the debug-record emitter | [I] |
| **0x00ABA8** | byte | 19 | **`promote[]`** — integral/unary promotions | [V] |
| **0x00AD26** | word | 56 | **`opflags[]`** — operator properties | [V] |
| **0x00AD96** | word | 13×13 | **`cvttab[][]`** — usual arithmetic conversions | [V] |
| **0x00B676** | byte | 128 | **`chartok[]`** — input character → token code | [V] |
| 0x00A6D6 | 6 B | 15 | libc `_doprnt` conversion dispatch — not ours | — |
| 0x00A730 | — | — | libc `"0123456789ABCDEF"` | — |
| 0x00A73C | long | 6 | libc stdio vector | — |

Two structural facts about how the switches are compiled, both worth knowing
before decoding any MWC binary:

**Dense switch → jump table.** The idiom is
```
        move.w  <selector>, d0
        subi.w  #<lowest case>, d0
        cmpi.w  #<count-1>, d0
        bhi     <default>
        lsl.w   #2, d0
        movea.w d0, a0
        adda.l  #<table>, a0
        movea.l (a0), a0
        jmp     (a0)
```
so the count is `cmpi` operand + 1 and the index expression is
`selector - <lowest case>`. There is no ambiguity and no need to guess.

**Sparse switch → linear search over `{word key; long target}`.** The idiom is
```
        movea.l #<table>, a0
        move.w  #<count-1>, d1
   loop addq.w  #4, a0
   test cmp.w   (a0)+, d0
        dbeq    d1, loop
        movea.l (a0), a0
        jmp     (a0)
```
`dbeq` falls out with `a0` pointing at the **last entry's** target, so the
last entry doubles as the `default` arm and its key is dead. Every such table
below therefore lists `count` entries of which `count-1` are real cases.

---

## 1. The type representation

### 1.1 The type codes

cc0's type codes are **its own**, and they are *not* cc1/cc3's
`typename[]` indices. They are **ordered by representation width**, which is
what makes `samesize()` (TEXT 0x000712) a set of range tests.

| Code | Type | `sizetab[]` | `promote[]` | `wiretype[]` (cc3 `sizecode[]`) |
|---:|---|---:|---:|---|
| 0 | *(none)* | 0 | 0 | 0 = `S8` |
| 1 | `char` | 1 | 5 | 0 = `S8` |
| 2 | `unsigned char` | 1 | 6 | 1 = `U8` |
| 3 | `short` | 2 | 5 | 2 = `S16` |
| 4 | `unsigned short` | 2 | 6 | 3 = `U16` |
| 5 | `int` | **2** | 5 | 2 = `S16` |
| 6 | `unsigned int` | **2** | 6 | 3 = `U16` |
| 7 | **pointer** | 4 | 7 | 8 = `Ptr` |
| 8 | `long` | 4 | 8 | 4 = `S32` |
| 9 | `unsigned long` | 4 | 9 | 5 = `U32` |
| 10 | `float` | 4 | **11** | 6 = `F32` |
| 11 | `double` | 8 | 11 | 7 = `F64` |
| 12 | `void` | 0 | 12 | 0 |
| 13 | `struct` (complete) | *tag* | 13 | 9 = `Blk` |
| 14 | `struct` (incomplete tag) | — | 14 | 0 |
| 15 | `union` (complete) | *tag* | 15 | 9 = `Blk` |
| 16 | `union` (incomplete tag) | — | 16 | 0 |
| 17 | `enum` (complete) | *tag* | 5 | 0 |
| 18 | `enum` (incomplete tag) | — | 5 | 0 |

**int is 16 bits.** Four independent confirmations: `sizetab[5] == 2`;
`mkicon()` (0x003C22) stores the value as a *word* and tags it type 5;
`wiretype[5] == 2 == S16`; and `samesize()` groups 3..6 as one width class
and 7..9 as another.

**`float` promotes to `double`.** `promote[10] == 11`, and every `float` row
and column of `cvttab` yields `double`.

Names for 14/16/18 come from cc0 itself: `isincomplete()` at 0x006DA2 tests
exactly `14 || 16 || 18`, and `sizeunknown()` at 0x006DD0 prints
`"size of %s \"%s\" is not known"` with `"structure"` for 14, `"union"` for
16 and `"enumeration"` for 18.

Code 7 being *pointer* rather than a derived form is the single most
surprising thing here, and it is deliberate: `etype()` (0x003F2A) reports 7
for **any** node that has a derivation list, whatever its base type. So
`cvttab`'s "ptr" row and column cover every pointer, array-after-decay and
function-after-decay in the language, and the base type stays available in
`e_type` for when the size is needed.

### 1.2 `sizetab[]` — DATA 0x00A7CC, 20 words

*Count:* the array is read at 0x000508 and 0x006D58 with an unbounded
`type * 2` index, so the count is not proved by a bound check. What is
proved is that entries 0..11 are the only nonzero ones and that entry 7 is
also addressed directly as the scalar `0x00A7DA` — "the size of a pointer" —
at 0x001C76 (`muls.w $a7da, d0`, pointer scaling) and 0x006CE2. Entries
12..19 are zero because those types get their size from a tag block, and
0x00A7F4 is the next table, so 20 is the largest the array can be.

*Index:* the type code.

```
0, 1, 1, 2, 2, 2, 2, 4, 4, 4, 4, 8, 0, 0, 0, 0, 0, 0, 0, 0
```

The object-size limit is enforced next to it: `tsize()` rejects anything
above `0x7FFF` with `"size of %s too large"`.

### 1.3 `promote[]` — DATA 0x00ABA8, 19 bytes

*Count:* 19 — the entry at index 18 is the last one before the string
`"illegal use of \"void\" type"` at 0x00ABBC, and 18 is also the largest type
code cc0 has (see `isincomplete()`).
*Index:* the type code. *Read at:* 0x001D54 and 0x001E9E, both in the
declaration checker (0x001CD0).

```
 0,  5,  6,  5,  6,  5,  6,  7,  8,  9, 11, 11, 12, 13, 14, 15, 16,  5,  5
```

This is the K&R integral promotion, plus `float -> double`, plus
`enum -> int` for both enum codes.

### 1.4 `wiretype[]` — DATA 0x00A7F2, 19 bytes

*Count:* 19, same argument as `promote[]`; 0x00A805 onward is the string
`"restlocals"`.
*Index:* the type code, read at 0x000692 in `fixtree()`'s output path.

```
 0,  0,  1,  2,  3,  2,  3,  8,  4,  5,  6,  7,  0,  9,  0,  9,  0,  0,  0
```

The values are exactly cc3's `sizecode[]` indices (`S8 U8 S16 U16 S32 U32
F32 F64 Ptr Blk`). **This is the type encoding cc0 puts on the wire.** A
node with a derivation list bypasses the table and is written as 8 (`Ptr`);
an incomplete tag reports its diagnostic and is written as 2 (`S16`); a
complete `enum` is resolved through its tag block first.

### 1.5 The derivation list

`mktlist()` at 0x003F92 allocates 8 bytes: `{long next; short kind; short
dim;}`. Kinds, all read off the code that tests them:

| Kind | Meaning | Evidence |
|---:|---|---|
| 0 | pointer to … | `eltsize()` 0x003E36 strips exactly kind 0 |
| 1 | function returning … | `funcdecay()` 0x003E74; `tsize()` 0x006CBA prints `"function"` |
| 2 | array of … | `arraydecay()` 0x003EC8; `tsize()` multiplies by `t_dim` |
| 3 | **flexible** array `[]` | `unflex()` 0x0039F0 rewrites kind 3 into kind 0 in place; `tsize()` also multiplies it out |

Kind 3 is a Mark Williams extension; the diagnostics `"bad flexible array
declaration"` and `"cannot declare flexible automatic array"` belong to it.

---

## 2. `cvttab[13][13]` — DATA 0x00AD96, 169 words

**This is cc0's usual-arithmetic-conversions table, and the answer to the
question this pass was opened for.**

*Count:* 13 × 13 = 169 words = 338 bytes, `0x00AD96 .. 0x00AEE7`, and
0x00AEE8 is the string `"new"`. Proved by the index computation at
0x0034F0, which is literally

```
0034F0  move.w  -$24(a6), d1        ; lt
0034F4  subq.w  #$1, d1
0034F6  muls.w  #$d, d1             ; * 13   <- the row stride
0034FA  add.w   -$22(a6), d1        ; + rt
0034FE  subq.w  #$1, d1
003502  lsl.l   #$1, d1             ; word entries
003506  adda.l  #$ad96, a0
```

*Index:* `cvttab[lt - 1][rt - 1]`, where `lt` and `rt` are `etype()` of the
left and right operand. There is **no bound check** — `etype()` guarantees
the range by collapsing 13..18 to 13 and mapping any derivation list to 7.
For a unary operator `rt` is 0 on entry and is set to `lt` at 0x0034E4.

### 2.1 Entry layout

| Bits | Name | Meaning |
|---|---|---|
| 0-5 | `CV_TYPE` | result type code (only 0..13 occur) |
| 6 `0x0040` | `CV_ASGCVT` | **assignment context:** wrap the right operand |
| 7 `0x0080` | `CV_CVTR` | wrap the **right** operand |
| 8 `0x0100` | `CV_CVTL` | wrap the **left** operand |
| 9 `0x0200` | `CV_FROML` | take result `(type, tlist, x)` from the left operand |
| 10 `0x0400` | `CV_FROMR` | take result `(type, tlist, x)` from the right operand |
| 11 `0x0800` | `CV_UNSIGN` | the result of the conversions is unsigned |
| 12 `0x1000` | `CV_ASGCAST` | assignment context: wrap with `Cast` (0x41), not `Conversion` (0x42) |

Bits 13-15 are never set anywhere in the table (OR of all 169 entries =
`0x1FCF`).

The wrapper node is built from a template on `binop()`'s stack whose type
field is `CV_TYPE` (or the dominant operand's type when `CV_FROML`/`CV_FROMR`
is set) — so **the widening is inserted at the operand, in the tree, with
the result type of the whole expression.** Nothing downstream decides where
it goes.

If `CV_FROML`/`CV_FROMR` is set *and* any of `0x01C0` is set, `binop()` also
builds `mkicon(eltsize(dominant))` and parks it in the template's
`e_right` — the pointer-arithmetic scale factor.

### 2.2 The suppression rule

Before anything is read out of the entry, 0x00351E does

```
        cvt = cvttab[lt-1][rt-1];
        if (samesize(op, lt, rt))
            cvt &= ~0x11C0;     /* CV_ASGCVT|CV_CVTR|CV_CVTL|CV_ASGCAST */
```

`samesize()` at 0x000712 is the *only* thing that can cancel a conversion,
and it is very narrow:

* it returns 0 immediately unless `op` is `=` (0x45), `Cast` (0x41), or one
  of the ten comparisons 0x28..0x31 — so for `+ - * / % & | ^ << >>` and
  every compound assignment the table's decision stands unconditionally;
* for those operators it returns 1 when both types are in 3..6 (two-byte)
  or both in 7..9 (four-byte);
* for a comparison it *also* returns 1 when one side is a pointer (7) and
  the other is a two-byte integer (3..6). That is the integer/pointer pun
  behind the `"integer pointer comparison"` diagnostic, and it means such a
  comparison is emitted with **no conversion node at all** even though the
  two operands differ in width. Read at 0x00078A: the range test is
  `3 <= t <= 7` on both operands, reached only after 3..6/3..6 and
  7..9/7..9 have both failed.
* the one-byte types 1 and 2 are **never** "the same size" as anything, so a
  `char`-sized operand always keeps whatever conversion the table gives it.

### 2.3 The table, raw

`cvttab[lt-1][rt-1]`, hex:

| lt \ rt | char | uchar | short | ushort | int | uint | ptr | long | ulong | float | double | void | struct |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| **char** | 01C5 | 09C6 | 01C5 | 09C6 | 0105 | 0946 | 1D00 | 0148 | 0949 | 01CB | 014B | 0000 | 0000 |
| **uchar** | 09C6 | 09C6 | 09C6 | 09C6 | 0986 | 0946 | 1D00 | 09C9 | 0949 | 01CB | 014B | 0000 | 0000 |
| **short** | 01C5 | 09C6 | 01C5 | 09C6 | 0105 | 0946 | 1D00 | 0148 | 0949 | 01CB | 014B | 0000 | 0000 |
| **ushort** | 09C6 | 09C6 | 09C6 | 09C6 | 09C6 | 0906 | 1D00 | 09C9 | 0949 | 01CB | 014B | 0000 | 0000 |
| **int** | 00C5 | 09C6 | 00C5 | 09C6 | 0005 | 0946 | 1D00 | 0148 | 0949 | 01CB | 014B | 0000 | 0000 |
| **uint** | 08C6 | 08C6 | 08C6 | 08C6 | 08C6 | 0806 | 1D00 | 09C9 | 0949 | 01CB | 014B | 0000 | 0000 |
| **ptr** | 0AC0 | 0AC0 | 0AC0 | 0AC0 | 0AC0 | 0AC0 | 0A00 | 0AC0 | 0AC0 | 0000 | 0000 | 0000 | 0000 |
| **long** | 00C8 | 09C9 | 00C8 | 09C9 | 00C8 | 09C9 | 1D00 | 0008 | 0949 | 01CB | 014B | 0000 | 0000 |
| **ulong** | 08C9 | 08C9 | 08C9 | 08C9 | 08C9 | 08C9 | 1D00 | 08C9 | 0809 | 01CB | 014B | 0000 | 0000 |
| **float** | 01CB | 01CB | 01CB | 01CB | 01CB | 01CB | 0000 | 01CB | 01CB | 01CB | 014B | 0000 | 0000 |
| **double** | 00CB | 00CB | 00CB | 00CB | 00CB | 00CB | 0000 | 00CB | 00CB | 00CB | 000B | 0000 | 0000 |
| **void** | 0000 | 0000 | 0000 | 0000 | 0000 | 0000 | 0000 | 0000 | 0000 | 0000 | 0000 | 0000 | 0000 |
| **struct** | 0000 | 0000 | 0000 | 0000 | 0000 | 0000 | 0000 | 0000 | 0000 | 0000 | 0000 | 0000 | 0200 |

### 2.4 The table, decoded

Result type, then flag letters:
`A` = `CV_ASGCVT`, `R` = `CV_CVTR` (convert right), `L` = `CV_CVTL` (convert
left), `l` = `CV_FROML`, `r` = `CV_FROMR`, `U` = `CV_UNSIGN`,
`C` = `CV_ASGCAST`. A dash for the type means 0 — "type clash" unless
`CV_FROML`/`CV_FROMR` supplies one.

| lt \ rt | char | uchar | short | ushort | int | uint | ptr | long | ulong | float | double | void | struct |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| **char** | int ARL | uint ARLU | int ARL | uint ARLU | int L | uint ALU | – LrUC | long AL | ulong ALU | double ARL | double AL | – | – |
| **uchar** | uint ARLU | uint ARLU | uint ARLU | uint ARLU | uint RLU | uint ALU | – LrUC | ulong ARLU | ulong ALU | double ARL | double AL | – | – |
| **short** | int ARL | uint ARLU | int ARL | uint ARLU | int L | uint ALU | – LrUC | long AL | ulong ALU | double ARL | double AL | – | – |
| **ushort** | uint ARLU | uint ARLU | uint ARLU | uint ARLU | uint ARLU | uint LU | – LrUC | ulong ARLU | ulong ALU | double ARL | double AL | – | – |
| **int** | int AR | uint ARLU | int AR | uint ARLU | int | uint ALU | – LrUC | long AL | ulong ALU | double ARL | double AL | – | – |
| **uint** | uint ARU | uint ARU | uint ARU | uint ARU | uint ARU | uint U | – LrUC | ulong ARLU | ulong ALU | double ARL | double AL | – | – |
| **ptr** | – ARlU | – ARlU | – ARlU | – ARlU | – ARlU | – ARlU | – lU | – ARlU | – ARlU | – | – | – | – |
| **long** | long AR | ulong ARLU | long AR | ulong ARLU | long AR | ulong ARLU | – LrUC | long | ulong ALU | double ARL | double AL | – | – |
| **ulong** | ulong ARU | ulong ARU | ulong ARU | ulong ARU | ulong ARU | ulong ARU | – LrUC | ulong ARU | ulong U | double ARL | double AL | – | – |
| **float** | double ARL | double ARL | double ARL | double ARL | double ARL | double ARL | – | double ARL | double ARL | double ARL | double AL | – | – |
| **double** | double AR | double AR | double AR | double AR | double AR | double AR | – | double AR | double AR | double AR | double | – | – |
| **void** | – | – | – | – | – | – | – | – | – | – | – | – | – |
| **struct** | – | – | – | – | – | – | – | – | – | – | – | – | – l |

Things worth reading off it:

* the `void` row and column are entirely zero → any arithmetic on `void` is
  a type clash, caught before this by the explicit test at 0x003194;
* `struct op struct` is `0x0200` — result type from the left operand, no
  conversion. That single entry is what makes **structure assignment** legal
  (`=` is the only operator that does not carry `NOSTRL`/`NOSTRR`);
* `pointer op float` and `pointer op double` are zero → "type clash";
* the whole `ptr` row/column carries `CV_UNSIGN`, so a pointer comparison
  becomes one of the unsigned forms `+> +>= +<= +<`. Pointers compare
  unsigned in this compiler;
* `uchar` and `ushort` rows never produce a signed result type. There is no
  entry anywhere in the table that turns an unsigned operand into a signed
  result;
* `int op uint` is `0x0946`: result `uint`, `CV_ASGCVT` and `CV_CVTL`. In
  an assignment `i = u` `samesize()` cancels it (both in 3..6). In
  `i | u` neither `CV_CVTR` nor `CV_ASGCVT` is consulted and `CV_CVTL` wraps
  the *int* in `Conversion uint` — a real, emitted, width-preserving node;
* by contrast `uchar op uint` is `0x0946` too but `samesize()` cannot cancel
  it, because type 2 is not in 3..6. So `uc |= u` emits a
  `Conversion U16` around an operand that is already `U16`. That is a
  concrete prediction, checkable with cc3's dump mode, and it is the shape
  of the spurious `Conversion U16` recorded in
  `../CC2/matching-mwc-output.md`.

---

## 3. `opflags[56]` — DATA 0x00AD26

*Count:* 56 words = 112 bytes, `0x00AD26 .. 0x00AD95`, and 0x00AD96 is
`cvttab`. Bound proved twice: `binop()` at 0x003242 indexes it with
`op - 0x14` after the caller has guaranteed `op <= 0x48`, and the expression
parser at 0x0028A4 guards with `token < 0x50` — `0x50 - 0x14 = 60`, and the
four entries 0x4C..0x4F would run into `cvttab`, so the real ceiling is the
0x48 the rest of the code enforces.
*Index:* `op - 0x14`.

The operator codes themselves are **cc3's `opname[]` index + 0x14**. That was
established by decoding the 45-arm constant folder (§5) whose arms appear in
exactly cc3's order, and it is why `Cast` = 0x41, `Conversion` = 0x42 and
`Field` = 0x43 — the wrapper node kinds recorded in `tree-nodes.md`.

| Bits | Name | Meaning | Read at |
|---|---|---|---|
| 0-4 `0x001F` | `OF_PREC` | binding power; 0 = not a binary operator | 0x0028D0 |
| 5 `0x0020` | `OF_NOSTRL` | left operand may not be struct/union | 0x003310 |
| 6 `0x0040` | `OF_RIGHTA` | right associative | 0x0028EC |
| 7 `0x0080` | `OF_LVAL` | left operand must be an lvalue | 0x003260 |
| 8 `0x0100` | `OF_NOFLT` | floating point not allowed on either side | 0x0032A8 |
| 9 `0x0200` | `OF_NOPTRR` | right operand may not be a pointer | 0x0032EE |
| 10 `0x0400` | `OF_NOPTRL` | left operand may not be a pointer | 0x0032DC |
| 11 `0x0800` | `OF_TRUTHR` | right operand is in a truth context | 0x003356 |
| 12 `0x1000` | `OF_TRUTHL` | left operand is in a truth context | 0x003340 |
| 13 `0x2000` | `OF_ASGOP` | assignment shaped: result type from the left | 0x0035D2 |
| 14 `0x4000` | `OF_NOSTRR` | right operand may not be struct/union | 0x003324 |

Bit 15 is never set; bit 4 of the precedence field is never set either
(largest binding power is 15).

| op | operator | word | prec | flags |
|---:|---|---|---:|---|
| 0x14 | `+` | 402D | 13 | NOSTRL NOSTRR |
| 0x15 | `-` | 402D | 13 | NOSTRL NOSTRR |
| 0x16 | `*` | 462E | 14 | NOSTRL NOPTRR NOPTRL NOSTRR |
| 0x17 | `/` | 462E | 14 | NOSTRL NOPTRR NOPTRL NOSTRR |
| 0x18 | `%` | 472E | 14 | NOSTRL NOFLT NOPTRR NOPTRL NOSTRR |
| 0x19 | `&` | 4729 | 9 | NOSTRL NOFLT NOPTRR NOPTRL NOSTRR |
| 0x1A | `\|` | 4727 | 7 | NOSTRL NOFLT NOPTRR NOPTRL NOSTRR |
| 0x1B | `^` | 4728 | 8 | NOSTRL NOFLT NOPTRR NOPTRL NOSTRR |
| 0x1C | `<<` | 472C | 12 | NOSTRL NOFLT NOPTRR NOPTRL NOSTRR |
| 0x1D | `>>` | 472C | 12 | NOSTRL NOFLT NOPTRR NOPTRL NOSTRR |
| 0x1E | `+=` | 62E2 | 2 | NOSTRL RIGHTA LVAL NOPTRR ASGOP NOSTRR |
| 0x1F | `-=` | 62E2 | 2 | NOSTRL RIGHTA LVAL NOPTRR ASGOP NOSTRR |
| 0x20 | `*=` | 66E2 | 2 | + NOPTRL |
| 0x21 | `/=` | 66E2 | 2 | + NOPTRL |
| 0x22 | `%=` | 67E2 | 2 | + NOPTRL NOFLT |
| 0x23 | `&=` | 67E2 | 2 | + NOPTRL NOFLT |
| 0x24 | `\|=` | 67E2 | 2 | + NOPTRL NOFLT |
| 0x25 | `^=` | 67E2 | 2 | + NOPTRL NOFLT |
| 0x26 | `<<=` | 67E2 | 2 | + NOPTRL NOFLT |
| 0x27 | `>>=` | 67E2 | 2 | + NOPTRL NOFLT |
| 0x28 | `==` | 402A | 10 | NOSTRL NOSTRR |
| 0x29 | `!=` | 402A | 10 | NOSTRL NOSTRR |
| 0x2A | `>` | 402B | 11 | NOSTRL NOSTRR |
| 0x2B | `>=` | 402B | 11 | NOSTRL NOSTRR |
| 0x2C | `<=` | 402B | 11 | NOSTRL NOSTRR |
| 0x2D | `<` | 402B | 11 | NOSTRL NOSTRR |
| 0x2E | `+>` | 0000 | 0 | — |
| 0x2F | `+>=` | 0000 | 0 | — |
| 0x30 | `+<=` | 0000 | 0 | — |
| 0x31 | `+<` | 0000 | 0 | — |
| 0x32 | `*@` deref | 0120 | 0 | NOSTRL NOFLT |
| 0x33 | `&@` address-of | 0080 | 0 | LVAL |
| 0x34 | `-@` negate | 0420 | 0 | NOSTRL NOPTRL |
| 0x35 | `~@` | 0520 | 0 | NOSTRL NOFLT NOPTRL |
| 0x36 | `!@` | 1000 | 0 | TRUTHL |
| 0x37 | `?` | 1004 | 4 | TRUTHL |
| 0x38 | `:` | 0044 | 4 | RIGHTA |
| 0x39 | `++@` | 00EF | 15 | NOSTRL RIGHTA LVAL |
| 0x3A | `--@` | 00EF | 15 | NOSTRL RIGHTA LVAL |
| 0x3B | `@++` | 00EF | 15 | NOSTRL RIGHTA LVAL |
| 0x3C | `@--` | 00EF | 15 | NOSTRL RIGHTA LVAL |
| 0x3D | `,` | 0001 | 1 | — |
| 0x3E | `Call` | 0020 | 0 | NOSTRL |
| 0x3F | `&&` | 1806 | 6 | TRUTHR TRUTHL |
| 0x40 | `\|\|` | 1805 | 5 | TRUTHR TRUTHL |
| 0x41 | `Cast` | 0000 | 0 | — |
| 0x42 | `Conversion` | 0000 | 0 | — |
| 0x43 | `Field` | 0000 | 0 | — |
| 0x44 | `sizeof` *(internal)* | 0040 | 0 | RIGHTA |
| 0x45 | `=` *(internal)* | 20C2 | 2 | RIGHTA LVAL ASGOP |
| 0x46 | typecheck *(internal)* | 0000 | 0 | — |
| 0x47 | initialiser *(internal)* | 0000 | 0 | — |
| 0x48 | argument comma *(internal)* | 0000 | 0 | — |
| 0x49-0x4B | — | 0000 | 0 | — |

Reading it as a language definition: `+ -` allow pointers and floats;
`* /` allow floats but not pointers; `% & | ^ << >>` allow neither; `&&
|| ! ?` put their operands in a truth context; `=` is the only operator
that allows a struct on either side; `&` (address-of) is the only unary
operator requiring an lvalue; and the four increments are the only
operators with binding power 15.

**Binding powers**, i.e. C's precedence as this compiler encodes it:

| Power | Operators |
|---:|---|
| 1 | `,` |
| 2 | `=` and all ten compound assignments (right associative) |
| 3 | *(unused)* |
| 4 | `?` `:` |
| 5 | `\|\|` |
| 6 | `&&` |
| 7 | `\|` |
| 8 | `^` |
| 9 | `&` |
| 10 | `==` `!=` |
| 11 | `>` `>=` `<=` `<` |
| 12 | `<<` `>>` |
| 13 | `+` `-` |
| 14 | `*` `/` `%` |
| 15 | `++` `--` |

Only the assignments, `:`, `sizeof` and the increments carry `OF_RIGHTA`.
The parser at 0x00256C always recurses as `expr(prec)`; a left-associative
operator escapes its own right operand by the `prec == minprec` test at
0x0028F2. `?` is special-cased and recurses with `prec - 1`.

---

## 4. Node-kind dispatch tables

### 4.1 `0x00A3D6`, 19 longs — symbol class → leaf node kind

*Count:* 19 — `cmpi.w #$12` at 0x003B90 after `subq.w #$1`, so index
`s_class - 1` over 0..18, i.e. classes 1..19.
*Index:* `s_class - 1`, in `symnode()` at 0x003B50.

| class | arm | result |
|---:|---|---|
| 1 | 0x003BBC | node kind 8 (auto), frame offset from `s_value` |
| 2 | 0x003BCC | node kind 5 (static), segment `s_seg`, offset `s_value` |
| 3,4,5,7 | 0x003BE6 | node kind 6 (extern), segment `s_seg`, `SYM *` in `e_right` |
| 6,8,9,10,11, 13-18 | 0x003BFA | `"identifier \"%s\" not usable"` |
| 12 | 0x003BE2 | node kind 7 (register), regno in `e_left` |
| 19 | 0x003BC8 | node kind 9 |

Class 18 never reaches the switch: 0x003B62 intercepts it and returns
`mkicon(s_value)` — that is the **enum constant**.

### 4.2 `0x00A37A`, 23 longs — operators with a special result type

*Count:* 23 — `subi.w #$32` then `cmpi.w #$16` at 0x00339C, so ops
0x32..0x48.
*Index:* `op - 0x32`, inside `binop()`.

Non-default arms: 0x32 `*@` → 0x00348A · 0x33 `&@` → 0x0034BE ·
0x36 `!@` and 0x37/0x38-adjacent → 0x0033FC (result `int`) ·
0x38 `:` → 0x0033BA · 0x3E `Call` → 0x003406 · 0x44/0x48 → 0x0033D4 /
0x003406. Everything else falls through to 0x0034E4, the `cvttab` lookup.

### 4.3 `0x00A45E`, 45 longs — the constant folder

*Count:* 45 — `subi.w #$14` then `cmpi.w #$2c` at 0x004264, so ops
0x14..0x40. `0x00A45E + 45*4 = 0x00A512`, the next table.
*Index:* `op - 0x14`, in `fold()` at 0x0041A2.

Reading this table in order is what established the operator numbering:

```
0x14 add       0x1E..0x27  no arm (the ten compound assignments)
0x15 sub       0x28 ==     0x2E..0x31 no arm (unsigned compares)
0x16 mul       0x29 !=     0x32 no arm (deref)
0x17 div       0x2A >      0x33 no arm (address-of)
0x18 mod       0x2B >=     0x34 neg
0x19 and       0x2C <=     0x35 complement
0x1A or        0x2D <      0x36 logical not
0x1B xor                   0x37..0x3E no arm
0x1C lsl                   0x3F &&
0x1D asr                   0x40 ||
```

Folding is done in 32 bits throughout; the result is an `N_LCON`/`long` node
if either operand was an `N_LCON`, otherwise an `N_ICON`/`int` node holding
the low word. So the type of a folded constant is decided by the operand
node kinds and never consults `cvttab`. `/` and `%` by zero are diagnosed
here and the fold is abandoned. The multiply, divide and modulus arms call
the libc 32-bit helpers at 0x0098EE, 0x0098AA and 0x009924 — the plain
68000 has no 32×32 multiply.

### 4.4 `0x00A24A`, 14 longs — class names for the unused-identifier warning

*Count:* 14 — `subq.w #$5` then `cmpi.w #$d` at 0x000FA4.
*Index:* `s_class - 5`, in the warning at 0x000F5E.

Arms: classes 6,7,9,10 → `"variable"` · 8 → `"label"` · 11 → `"type
definition"` · 12 → `"register variable"` · 5 and 13..18 → no warning.
This, with §4.1, is where the storage-class numbering comes from.

### 4.5 `0x00A282`, 11 longs · `0x00A2AE`, 3 longs

`0x00A282`: `subq.w #$8`, `cmpi.w #$a` at 0x001A2A — index `s_class - 8`,
11 arms, inside the debug-record emitter (0x00196A). **[I]** — not read.

`0x00A2AE`: `cmpi.w #$2` at 0x001DC4 on `tlist->t_kind` — 3 arms, in the
declaration checker. **[I]** — not read, but it confirms that only kinds
0..2 reach that point, i.e. that `unflex()` has already removed kind 3.

---

## 5. The sparse (search) switches

All ten, with the count taken from each site's own `move.w #N, d1`. The last
row of each is the `default`.

### 5.1 `0x00A2BA`, 10 entries — `"missing %s"` (site 0x00242A) [V]

Keys are token codes and the arms select the name printed. **This table is
how the punctuation token codes were established.**

| key | token | name printed |
|---:|---|---|
| 0x38 | `:` | `":"` |
| 0x3D | `,` | `","` |
| 0x66 | `;` | `";"` |
| 0x6A | `{` | `"{"` |
| 0x6B | `}` | `"}"` |
| 0x6D | `]` | `"]"` |
| 0x6E | `(` | `"("` |
| 0x6F | `)` | `")"` |
| 0xB0 | `while` | `"while"` (token 176, from `cc0tok.h`) |
| *(default)* | | `"{Something}"` |

The `0xB0` entry is the proof that these keys are the same token numbers as
the keyword table's.

### 5.2 `0x00A2F6`, 7 entries — postfix operators (site 0x00259A) [S]

`0x39 ++` · `0x3A --` · `0x64 .` · `0x65 ->` · `0x6C [` · `0x6E (` ·
default = end of postfix chain.

### 5.3 `0x00A320`, 15 entries — primary / unary expression (site 0x002AA0) [S]

`0x01` int literal · `0x02` long literal · `0x03` floating literal ·
`0x15 -` · `0x16 *` · `0x19 &` · `0x35 ~` · `0x36 !` · `0x39 ++` ·
`0x3A --` · `0x44 sizeof` · `0x6E (` · `0x70` identifier · `0x73` string
literal · default = `"error in expression syntax"`.

Note that literal token codes 1, 2, 3 are the same numbers as node kinds 1,
2, 3 — an int, long and floating constant respectively.

### 5.4 `0x00A422`, 10 entries — leaf-node writer (site 0x0040D0) [S]

Keys 1, 2, 3, 5, 6, 7, 8, 9, 0x43 and a default: exactly the leaf node kinds
of §4.1 plus `Field`.

### 5.5 `0x00A512`, 20 entries — declaration specifiers (site 0x0044B2) [S]

Keys are the keyword tokens from `cc0tok.h`: `0x96 int`, `0x97 char`,
`0x98 float`, `0x99 double`, `0x9A void` (all → 0x0044E4, the base-type
arm); `0x9B struct`, `0x9C union` (→ 0x004512); `0x9D enum` (→ 0x004536);
`0x9E long` (→ 0x0044D8); `0x9F short` (→ 0x0044D2); `0xA0 unsigned`
(→ 0x0044DE); `0xA1 extern`, `0xA2 static`, `0xA3 register`, `0xA4 typedef`,
`0xA5 auto` (all → 0x004556, the storage-class arm); `0xB3 readonly`
(→ 0x004586); `0xB4 alien` (→ 0x00458E); `0x70` identifier (→ 0x004596,
the typedef-name case); default 0x0045F4.

Note the grouping: `long`, `short` and `unsigned` each have their own arm
and are *adjectives* applied to a base type, which is what produces
`"inappropriate \"long\"" / "\"short\"" / "\"unsigned\""` and
`"too many adjectives"`. There is no `signed` keyword.

### 5.6 `0x00A58A`, 17 entries — the lexer's dispatch (site 0x005ABC) [S]

The site is `move.w d0, $d2f8` — it **stores the token** and then
dispatches. Keys `0x14 +`, `0x15 -`, `0x17 /`, `0x19 &`, `0x1A |`,
`0x2A >`, `0x2D <`, `0x36 !`, `0x45 =`, `0x64 .`, `0x67`, `0x68`, `0x69`,
`0x70`, `0x71`, `0x72`; default 0x005F44. These are the one-character
tokens that can begin a longer one (`++`, `+=`, `//`, `&&`, `>>=` …).
`0x45` is the plain assignment operator — that is where op 0x45 comes from.

### 5.7 `0x00A5F0`, 17 entries — backslash escapes (site 0x0060AC) [S]

Keys `0x0A` (a newline, i.e. line splicing), `0x30..0x37` (octal digits),
`0x61 a`, `0x62 b`, `0x66 f`, `0x6E n`, `0x72 r`, `0x74 t`, `0x76 v`;
default 0x006138. So MWC 1.0.4 already had `\a`.

### 5.8 `0x00A656`, 16 entries — the statement dispatcher (site 0x006E6E) [S]

Keys `0xFFFF` = end of file, `0x66` `;` (empty statement), `0x6A` `{`
(compound), `0x70` identifier (label or expression statement), and the
statement keywords from `cc0tok.h`: `0xA6 default`, `0xA7 do`, `0xAA goto`,
`0xAB if`, `0xAC return`, `0xAD switch`, `0xAE continue`, `0xAF for`,
`0xB0 while`, `0xB1 break`, `0xB2 case`; default 0x007668.

`0xFFFF` is the EOF token, matching `main()`'s `cmpi.w #$ffff` at 0x0008A8.

### 5.9 `0x00A6B6`, 4 entries — cc0's own `%`-conversions (site 0x007C92) [S]

Keys `0x64 d`, `0x70 p`, `0x73 s`, default. cc0's diagnostic printer
(0x007BCE) does not use libc's `printf`; it has its own three-conversion
formatter. That is why every diagnostic in `strings.txt` uses only
`%s`, `%d` and `%p`.

### 5.10 `0x00A6D6`, 15 entries — libc `_doprnt` (site 0x008220)

Keys `D O U X c d e f g o r s u x`. Not cc0's; listed so the next reader
does not chase it. Note `%r` and the upper-case long conversions — that is
the Mark Williams `printf` extension already recorded in `../CC3/cc3.c`.

---

## 6. Byte tables not decoded

| Address | Extent | What is known |
|---|---|---|
| 0x00AB58 | 2 words | not a table: two scalars, a "file record emitted" flag (0x00AB58) and a "last line emitted" (0x00AB5A) |
| 0x00AB5C | ~0x14 B | read at 0x001AE0 with a computed index, in the debug-record emitter. Contents `00 00 00 01 02 03 04 05 06 FF 07 08 09 0A 0B 0C 0C 0D 0D 0E` — a map onto a smaller code space with `0xFF` for "invalid". **[I]** |
| 0x00AB70 | 4 B | read at 0x001A96, same function. `0E 00 0F 10` **[I]** |
| 0x00AB74 | ~0x18 B | read at 0x00197E, same function. `11 FF FF 1F 23 15 16 17 FF 17 1E FF FF 18 21 19 1A 1B 26 27 24 20 22 00` **[I]** |
| 0x00AD4E, 0x00AD5A | — | **Not separate tables.** A scan of DATA turned these up as apparently structured runs (`402A 402A 402B 402B 402B 402B` at 0x00AD4E; `0001 0020`, `0080 0420`, `0044`, `00EF ×4`, `1806`, `1805`, `20C2` at 0x00AD5A). They are both *inside* `opflags[]`: 0x00AD26 + 56 × 2 = 0x00AD96, and the values are its comparison and unary entries. Recorded only to note the check — chasing runs of plausible-looking data instead of finding the indexing site is exactly the mistake `../BRIEF.md` warns about, and this is what it looks like when it nearly happens. |
| 0x00AEB0 | 0x38 B | zero, the tail of `cvttab`'s 13×13 (rows 12 and 13 are all zero) |

---

## 6a. `chartok[128]` — DATA 0x00B676, the lexer's character → token map [V]

*Count:* 128 bytes, `0x00B676 .. 0x00B6F5`; 0x00B6F6 is the string
`"illegal character (%d decimal)"`, and the index is the raw input byte with
the high bit already tested (0x005A9C branches to `token = -1` first).
*Index:* the input character. *Read at:* 0x005AAC (and six more sites in the
lexer at 0x005B14, 0x005B6C, 0x005E5A, 0x005EC4, 0x005ED2, 0x005FDA).

```
        move.w  d7, a0
        adda.l  #$b676, a0
        move.b  (a0), d0
        move.w  d0, $d2f8       ; = token
```

The values **are the token codes**, stored directly into `token`. So this
table plus the keyword table in `cc0tok.h` is cc0's complete token
numbering:

| Character(s) | token | Meaning |
|---|---:|---|
| `+` | 0x14 | also the operator code for `+` |
| `-` | 0x15 | |
| `*` | 0x16 | |
| `/` | 0x17 | |
| `%` | 0x18 | |
| `&` | 0x19 | |
| `\|` | 0x1A | |
| `^` | 0x1B | |
| `>` | 0x2A | |
| `<` | 0x2D | |
| `~` | 0x35 | |
| `!` | 0x36 | |
| `?` | 0x37 | |
| `:` | 0x38 | |
| `,` | 0x3D | |
| `=` | 0x45 | |
| `.` | 0x64 | |
| *(none)* | 0x65 | `->`, built by the lexer from `-` `>` |
| `;` | 0x66 | |
| `#` | 0x67 | preprocessor line |
| NUL-0x08, 0x0E-0x1F, `$`, `@`, `\`, backquote, 0x7F | 0x68 | illegal character |
| tab, LF, VT, FF, space | 0x69 | white space |
| `{` | 0x6A | |
| `}` | 0x6B | |
| `[` | 0x6C | |
| `]` | 0x6D | |
| `(` | 0x6E | |
| `)` | 0x6F | |
| `A`-`Z` `a`-`z` `_` | 0x70 | identifier |
| `0`-`9` | 0x71 | numeric literal |
| `'` | 0x72 | character literal |
| `"` | 0x73 | string literal |

The one-character tokens that can begin a longer one (`+ - / & | > < ! = .`)
go on to the dispatch of §5.6, which is what turns `+` into `++` (0x39) or
`+=` (0x1E), `-` `>` into 0x65, `/` `*` into a comment, and so on. `token`
is a word at BSS **0x00D2F8**, and `-1` is end of file (set at 0x005A9E and
tested by `main()` at 0x0008A8 and by the statement dispatcher's `0xFFFF`
key).

Note that the operator tokens are numerically **identical** to the operator
codes of §3 — the lexer produces the tree's operator code directly, which
is why `opflags[]` can be indexed with `token - 0x14` in the parser and with
`op - 0x14` in `binop()`.

Literal tokens 1, 2 and 3 (int, long, floating) are *not* in this table:
the number scanner at 0x006144 chooses among them after reading the digits,
and they coincide with node kinds 1, 2 and 3.

---

## 7. The record stream cc0 writes

Not a table, but the reason the tables matter, and it settles an open
question in `../CC3/intermediate-format.md`.

`outrecord()` at 0x004028 writes a **one-byte record tag** and then walks the
expression. The tags written with a literal constant are 1, 2, 3, 5, 6, 7,
8, 10, 11, 13, 17, 18, 19, 20, 23, 25 and 27; six more sites write a tag
held in a variable. Tags 0x15 and 0x16 are the two that get a word payload
(0x00404A) — and in cc3's reader, tags 21 and 22 are `jump if true` and
`jump if false`, the two that carry a label word.

**So cc0 writes the same record format cc3 reads.** cc1 is a rewriter over
that stream, not a translator into a different one. Earlier passes of this
reconstruction went back and forth on whether cc3's input was cc1's or
cc2's output; from the writer's side the answer is that cc0, cc1 and cc3 all
speak one format and cc2 is the other back end over it.

One caution against over-reading: at 0x001560 cc0 writes tag 0x1B and then
**immediately** writes the byte 0x1C. It is tempting to call that "cc0 emits
tag 28", which would tidily explain why cc3 has a name for tag 28 but
rejects the record. It is not what the code does — 0x1C there is the first
byte of tag 0x1B's payload. cc3's leftover name for tag 28 remains
unexplained.

---

## 8. What is not reconstructed

Code: see the block at the end of `cc0.c`. In brief, 153 functions and
32 168 bytes are cc0 proper; the type and conversion machinery, the symbol
table, the allocators, the precedence loop and the output fix-up pass are
transcribed, and the lexer (2 492 B), the declaration parser (5 630 B), the
statement parser (2 128 B) and the segment/storage assignment (1 814 B) are
identified but not transcribed. 67 functions and 9 378 bytes from 0x007DA8
are the bundled libc and were not examined.

Tables: everything in §6 marked **[I]** — the four byte tables in the
debug-record emitter (0x00AB5C, 0x00AB70, 0x00AB74), the contents of the
lexer's character-class table at 0x00B676, and the two jump tables
0x00A282 and 0x00A2AE whose dispatch sites were located but whose arms were
not read.

Data regions not attributed at all:

| Address | Size | Note |
|---|---|---|
| 0x00A6CC | 2 B | `"\|p"` — tail of a libc string |
| 0x00A740 | 0x18 B | libc stdio vectors (0x00A740 read at 0x009626, 0x00A74C at 0x0096B6) |
| 0x00AD5A | — | inside `opflags[]`, see §6 |
| 0x00BBC0-0x00BCF1 | 306 B | libc: `printf`'s floating-point message, `ctime` tables, `"TIMEZONE"` |

BSS not attributed: 0x00BCF2-0x00BD3D (76 B), 0x00BDCC-0x00BE4B (128 B),
0x00BF5E-0x00BF6B (14 B), 0x00D2FA-0x00D3B9 (192 B). Note 0x00D2FA is
cleared by `main()` at 0x000894 and 0x00BA46 is set to -1 there; neither was
identified.

---
---

# 20. Tables and layouts decoded in the 0x002E60 – 0x00593B pass

Appended, not rewritten. Everything above stands except where a numbered
correction below says otherwise. Confidence marks as in `../BRIEF.md`.

## 20.1 `basetype[5]` — DATA 0x00B374, 5 words [V]

*Index:* `token - T_INT` (`token - 0x96`), computed at 0x0044F4 inside
`declspecs()`.
*Count:* **five, established by tiling, not by a bound.** The indexing site
has no bound check at all — the bound is enforced upstream by the search
switch at 0x00A512, whose only keys routed to this arm are 0x96..0x9A. The
table's own extent is proved by what follows it: `0x00B374 + 5*2 = 0x00B37E`
is `classmap[]` (§20.2), and `0x00B37E + 5*2 = 0x00B388` is the string
`"multiple classes"`. Twenty bytes of DATA, two tables, then the string pool
— the two tables tile the gap exactly.

```
b374:  00 05  00 01  00 0a  00 0b  00 0c
```

| token | keyword | value | type |
|---|---|---:|---|
| 0x96 | `int` | 5 | TY_INT |
| 0x97 | `char` | 1 | TY_CHAR |
| 0x98 | `float` | 10 | TY_FLOAT |
| 0x99 | `double` | 11 | TY_DOUBLE |
| 0x9A | `void` | 12 | TY_VOID |

Note what is **not** here: `short`, `long` and `unsigned` have no entry
because they are adjectives, applied afterwards as arithmetic on the type
code (`long` → 8 or 11, `short` → 3, `unsigned` → `++type`). That is the
whole reason the type codes are laid out in signed/unsigned pairs.

## 20.2 `classmap[5]` — DATA 0x00B37E, 5 words [V]

*Index:* `token - T_EXTERN` (`token - 0xA1`), computed at 0x004568.
*Count:* five, same tiling argument as §20.1.

```
b37e:  00 05  00 02  00 0c  00 0b  00 01
```

| token | keyword | class |
|---|---|---:|
| 0xA1 | `extern` | **5** |
| 0xA2 | `static` | **2** |
| 0xA3 | `register` | **12** |
| 0xA4 | `typedef` | **11** |
| 0xA5 | `auto` | **1** |

**This is the anchor the storage-class numbering was missing.** It confirms
`SC_AUTO` 1, `SC_STATIC` 2, `SC_TYPEDEF` 11 and `SC_REGISTER` 12 directly
from the keyword, and it **corrects `SC_EXTERN`**: the class a source
`extern` produces is **5**, not 3. Classes 3, 4, 6, 7 are assigned later by
`declcheck()` (0x001CD0) from the class *and* the context — 4 is what
`extdef()` uses for a file-scope declaration with no storage class
(0x00097C), and 6 is what `declarator()` gives an undeclared K&R parameter
name (0x004906).

Three earlier observations fall into place with 5 = "declared `extern`,
never defined here":

* §4.4: classes 5 and 13..18 produce **no** "is not used" warning. An
  unused `extern` declaration is not a warning; an unused definition is.
* `tsize()`'s wrapper (0x006BA0, and identically 0x006B52/0x006C02) reports
  `"sizeof(%s) set to %d"` **only for class 5** — the one class whose object
  the compiler has never seen a definition of.
* Classes 2, 3, 4 are exactly the set that `initialiser()` (0x0054A2) and
  `structinit()` (0x00573E) emit zero-fill records for, i.e. the
  statically-allocated ones; and classes 1, 12, 19 are exactly the set
  `isdynamic()` (0x005962) reports as frame-resident.

Class numbering as now known:

| class | meaning | evidence |
|---:|---|---|
| 1 | `auto` | classmap; `isdynamic` |
| 2 | `static` | classmap |
| 3, 4 | statically allocated definitions | `extdef` 0x00097C; the 2/3/4 tests |
| 5 | `extern`, no definition seen | classmap; §4.4; the size guess |
| 6 | K&R parameter name, not yet declared | `declarator` 0x004906 |
| 7 | (external, → N_EXTERN) | §4.1 |
| 8 | label | §4.4 |
| 10 | keyword | `initkw` |
| 11 | `typedef` | classmap |
| 12 | `register` | classmap; `isdynamic` |
| 13 | **struct tag** | `structbody` 0x004ADA/0x004B6C |
| 14 | **union tag** | `structbody`; `tagcheck` 0x005474 |
| 15 | enum tag | §0; `enumbody` 0x0050BA |
| 16 | **struct member** | `structbody` 0x004ACA |
| 17 | **union member** | `structbody` 0x004AE6 |
| 18 | enum constant | `enumbody` 0x0051FC |
| 19 | argument | §4.1; `isdynamic` |
| 20 | (level-1, like 6 and 19) | `declarator` 0x004A08 |

## 20.3 `0x00A512` — the 20-entry declaration-specifier switch, confirmed [V]

§5.5 listed this table from its dispatch site. Reading the data confirms the
count **and** the sparse-switch sentinel rule of `../BRIEF.md` exactly:

```
 0  key 0x70 -> 0x004596        10  key 0x9f -> 0x0044d2
 1  key 0x96 -> 0x0044e4        11  key 0xa0 -> 0x0044de
 ...                            ...
 9  key 0x9e -> 0x0044d8        18  key 0xb4 -> 0x00458e
                                19  key 0x70 -> 0x0045f4   <- DEAD
```

Entry 19's key is `0x70`, a **duplicate of entry 0's**, and its target is the
default arm. Nineteen real cases. The table runs `0x00A512..0x00A589` and
0x00A58A is the next table — no gap.

## 20.4 The TAG block — the `x` half of a type triple [V]

Not a static table, but the structure every `x` value points at, and it was
never described. Built by `xalloc(6)` at 0x004C0A (struct/union) and
0x005120 (enum); grown by `addlist()` (0x005348).

| Offset | Field | Meaning |
|---|---|---|
| +0x00 | `t_ref` | reference count, initialised to 1; `declspecs()` bumps it at 0x0045EE and `structbody`/`enumbody` bump it on a tag reference; `tagrelease()` (0x000E58) drops it |
| +0x02 | `t_n` | number of members / enumerators |
| +0x04 | `t_size` | struct/union: **size in bytes**. enum: **the base TYPE CODE** |
| +0x06 | `t_item[]` | `SYM *`, in declaration order |

`t_size` being two different things is what makes `etype()` (0x003F2A) read
`*(short *)(e_x + 4)` for an enum and `tsize()` read the same word as a byte
count for a struct — one field, two meanings, disambiguated by the type code.

`addlist()` reallocates whenever `t_n % 16 == 0`, to `(t_n + 16) * 4 + 6`
bytes, copying `t_ref` and `t_size` across and `free()`ing the old block. So
**a `TAG *` is invalidated by every 16th member** and must never be cached
across a member declaration.

**`x` is polymorphic and the type code says which.** For a *complete* tag
(codes 13, 15, 17) `x` is a `TAG *`. For an *incomplete* one (14, 16, 18) it
is the `SYM *` of the tag name — which is why `sizeunknown()` can print
`"size of %s \"%s\" is not known"` with a name.

### 20.4a Correction to §1.2 / `tsize()`

`cc0.c`'s prototype `short tsize(short type, SYM *sym, TLIST *tl)` names the
second parameter wrongly. It is the type's **`x`** — a `TAG *` or a `SYM *`
per the rule above. Read off the two one-symbol wrappers, which both push
`s->s_x` there:

```
006B5E  move.l  $6(a5), -(a7)     ; s->s_tlist   -> arg3
006B62  move.l  $a(a5), -(a7)     ; s->s_x       -> arg2
006B66  move.b  $5(a5), d0 ; ext.w d0
006B6C  move.w  d0, -(a7)         ; s->s_type    -> arg1
006B6E  jsr     $6c50
```

0x006B52 is `symsize(SYM *)`; 0x006C02 is the same with an explicit `tlist`
override, `symsize2(SYM *, TLIST *)`. Both add the class-5 size guess.

## 20.5 Additions to §7 — record tags written outside `outrecord()`

§7 says tags 0x15 and 0x16 are "the two that get a word payload". That is
true of `outrecord()` (0x004028) and only of it. Four more tags carry a
payload written by their own callers:

| Tag | Payload | Written at | Meaning |
|---:|---|---|---|
| 6 | word | 0x0056EE, 0x005872, 0x00591C | **zero fill** *n* bytes; emitted for a short initialiser tail and for the holes between struct members |
| 13 | word | 0x002536 | **line number**, written by `exprline()` before every statement expression |
| 0x13 = 19 | length byte + that many bytes | 0x003D44 | **literal data**; a string literal is emitted in chunks of at most **ten** characters plus a NUL |
| 0x17 = 23 | byte | 0x007AAC | **set segment**; emitted by `setseg()` only when the segment actually changes, and the current segment lives at BSS 0x00BA46 (seeded with −1 by `main()`, which is what the first pass saw at 0x000894) |

Also new, from `outexpr()` (0x004080): **a node whose wire type is 9 (`Blk`)
is followed by an extra size word**, taken from `t_size`. That is how an
aggregate's size reaches cc1 — per node, not by a symbol lookup.

## 20.6 BSS 0x00BDCC – 0x00BE4B, previously unattributed [V]

| Address | Size | What |
|---|---:|---|
| 0x00BDCC | 2 | `commastop` — while nonzero, a top-level `,` **terminates** an expression instead of being the comma operator (tested at 0x00287C). Bracketed by `++`/`--` around every constant-expression parse: array bound 0x00301C, bit-field width 0x004DE8 / 0x004E80, enum value 0x0051B8, initialiser element 0x00564E |
| 0x00BDCE | 2 | still unidentified |
| 0x00BDD0 | 2 | `nargs` — K&R parameter names collected so far |
| 0x00BDD2 | 120 | `SYM *argtab[30]` — them. The cap 30 is the literal `cmpi.w #$1e` at 0x0048CE; over-run is `fatalerr("too many arguments")` |
| 0x00BE4A | 2 | still unidentified |

## 20.7 DATA 0x00A868 — `tagserial` [V]

A word immediately after `lineno` (0x00A866). `structbody()` takes its value
as the **member name space** for the body it is about to parse and then
increments it — **unless `variant[3] & 2` is set**, in which case it is left
alone and every struct and union in the translation unit shares one member
name space. That is v6/v7 C, where a member name denoted the same offset in
every structure, kept as a command-line switch. The same bit enables the
`union { struct inner; … }` member-merge at 0x004CF2.

Members are installed in that space with class 16 (struct) or 17 (union), so
`.`/`->` resolution is a hash lookup keyed on the aggregate, not a scan of
`t_item[]`.

## 20.8 Two more `variant` bits, read

| Bit | Site | Effect |
|---|---|---|
| `variant[3] & 1` | 0x0013DC (`initkw`) | enables the `alien` keyword (already recorded) |
| `variant[3] & 2` | 0x004AAA, 0x004CF2 | v6 shared member name space **and** the union/struct member merge |
| `variant[0] & 0x20` | 0x00250E | `notkr()`: "construction not in Kernighan and Ritchie" |

## 20.9 Correction to §4.2 — `0x00A37A`, the 23 special-result arms [V]

§4.2 gave the arms from the dispatch site and guessed at the mapping. The
table has now been **dumped**, and three of its arms were mis-attributed. All
23 longs, `index = op - 0x32`:

| op | | arm | what the arm does |
|---|---|---|---|
| 0x32 | `*@` | 0x00348A | strip one `TL_PTR`; "indirection through non pointer" |
| 0x33 | `&@` | 0x0034BE | add one `TL_PTR` |
| 0x34 | `-@` | 0x0034E4 | *default* → `cvttab` |
| 0x35 | `~@` | 0x0034E4 | *default* |
| 0x36 | `!@` | 0x0033FC | result `int` |
| **0x37** | **`?`** | **0x0033BA** | "mismatched conditional", then fall into 0x0033D4 |
| **0x38** | **`:`** | **0x0034E4** | *default* → `cvttab`. **No special arm.** |
| 0x39-0x3C | `++ --` | 0x0034E4 | *default* |
| **0x3D** | **`,`** | **0x0033D4** | result triple from the **right** operand |
| 0x3E | `Call` | 0x003406 | strip one `TL_FUNC`; type-check one argument |
| 0x3F | `&&` | 0x0033FC | result `int` |
| 0x40 | `\|\|` | 0x0033FC | result `int` |
| 0x41-0x47 | | 0x0034E4 | *default* |
| **0x48** | **arglst** | **0x0033D4** | result triple from the **right** operand |

What §4.2 got wrong and why it matters:

* **0x0033BA is `?`, not `:`.** So the "mismatched conditional" test is on
  `?`'s right operand, and a `?` node takes its whole triple from the `:`
  node underneath it. A `?` therefore **never consults `cvttab` and never
  wraps either operand.**
* **`:` has no arm at all** — it goes to the `cvttab` lookup like any binary
  operator. That is what makes the `op == ':'` block at 0x0036DE live code:
  the two arms of a conditional are reconciled there, through the table, with
  the null-pointer case switching the template to `Cast` at **0x003708**
  (one site, shared by both arms).
* **0x0033D4 was missed entirely.** It is `,`'s and the argument comma's arm,
  and it says the comma operator's result type is the **right** operand's -
  which the earlier account attributed to the default `cvttab` path.
* Note also what the `:` path does *not* do: if the two arms differ and
  neither is a pointer (`lt != 7` and `rt != 7`), 0x00371A falls straight
  through with **no diagnostic**, and the table's result type stands. Only a
  pointer facing a non-zero non-pointer is a "type clash" here.

`cc0.c`'s `binop()` transcription is corrected inline at the same place, with
the dump as the evidence.

---
---

# 30. Tables and layouts decoded in the 0x000110 – 0x002E5F pass

Section numbers 30.x, chosen so they cannot collide with the 20.x block
above. Everything here was found by reading the code that indexes it, and
every count is stated with the instruction or the adjacent datum that
proves it.

**No pointer-reached routines exist in CC0.PRG.** Every long in DATA that
falls in TEXT range belongs to a jump or search table already catalogued
here, and the only `move.l #<text address>` instructions anywhere in the
binary are libc's stdio get/put vectors at 0x00855A onward. So for cc0
the `funcmap` target count and the function count coincide, and the
`BRIEF.md` caveat about invisible functions does not bite. In particular
there is **no `casecmp` at 0x0005F4**: that address is inside an
instruction in the middle of `fixtree()`, cc0 never calls `qsort`, and the
switch table is written directly by `addcase()` at 0x00786C.

## 30.1 `typemapb[20]` — DATA 0x00AB5C, 20 bytes [V]

**This corrects §6.** §6 lists a byte table at 0x00AB5C with the contents
`00 00 00 01 02 03 04 05 06 FF 07 08 09 0A 0B 0C 0C 0D 0D 0E`. That
transcription starts **two bytes early**: 0x00AB58 is the `dbgfileflag`
word (initialised to 0xFFFF) and 0x00AB5A is `dbgline`. The table proper
begins at 0x00AB5C.

*Count:* 20 — the type codes are 0..18 and index 19 exists as a zero
pad; 0x00AB70 is the next table.
*Index:* the cc0 type code. *Read at:* 0x001ADC, in `dbgsym1()`.

```
 0,  1,  2,  3,  4,  5,  6, FF,  7,  8,  9, 0A, 0B, 0C, 0C, 0D, 0D, 0E, 0E,  0
```

| cc0 type | debug code | | cc0 type | debug code |
|---|---:|---|---|---:|
| 1 `char` | 1 | | 10 `float` | 9 |
| 2 `unsigned char` | 2 | | 11 `double` | 10 |
| 3 `short` | 3 | | 12 `void` | 11 |
| 4 `unsigned short` | 4 | | 13/14 `struct` | **12** |
| 5 `int` | 5 | | 15/16 `union` | **13** |
| 6 `unsigned int` | 6 | | 17/18 `enum` | **14** |
| **7 pointer** | **0xFF = invalid** | | | |
| 8 `long` | 7 | | | |
| 9 `unsigned long` | 8 | | | |

Two things read off it:

* **type 7 is deliberately invalid.** A pointer is described by the
  derivation chain (§30.2), never as a base type, so reaching this entry
  is an internal error — `icerror("bad value in debug on line %d", 336)`.
* the complete/incomplete pair maps to **one** debug code, and codes 12,
  13 and 14 are exactly the three that make `dbgsym1()` call `dbgbody()`
  (`d7 == 12 || 13 || 14` at 0x001B22). So the code that says "this is an
  aggregate" and the code that says "emit its members" are the same test,
  which is the strongest available confirmation of the mapping.

## 30.2 `tlmapb[4]` — DATA 0x00AB70, 4 bytes [V]

**Also corrects §6**, which gives this as `0E 00 0F 10`.

*Count:* 4 — indexed by `TLIST.t_kind`, which has exactly four values,
and 0x00AB74 is the next table.
*Index:* `tl->t_kind`. *Read at:* 0x001A92.

```
0F, 10, 11, FF
```

| kind | | debug code |
|---:|---|---:|
| 0 | pointer to … | 0x0F |
| 1 | function returning … | 0x10 |
| 2 | array of … | 0x11 |
| 3 | **flexible array** | **0xFF = invalid** |

Kind 3 being invalid is not a bug: `unflex()` rewrites every reachable
kind-3 cell to kind 0 before it can be described, and a kind 3 arriving
here is `icerror(..., 329)`.

## 30.3 `classmapb[22]` — DATA 0x00AB74, 22 bytes [V]

**Also corrects §6**, which gives 24 bytes starting one byte early
(0x00AB73 is the 0xFF pad at the end of `tlmapb`).

*Count:* **22**, proved by what follows: 0x00AB74 + 22 = 0x00AB8A, and
0x00AB8A is the string `"bad value in debug on line %d"`. Storage
classes run 1..20, so the array covers 0..21 with a 0 pad at the end.
*Index:* `SYM.s_class`. *Read at:* 0x00197E, in `dbgsym1()`.

```
FF, 1F, 23, 15, 16, 17, FF, 17, 1E, FF, FF, 18,
21, 19, 1A, 1B, 26, 27, 24, 20, 22, 00
```

| class | what it is | debug code | notes |
|---:|---|---:|---|
| 0 | — | 0xFF | invalid |
| 1 | auto | 0x1F | has a value |
| 2 | static, block scope | 0x23 | has a value |
| 3 | `extern` declaration | 0x15 | name written with `putname()` |
| 4 | external definition | 0x16 | ditto |
| 5 | function declared, no storage | 0x17 | ditto |
| 6 | parameter name, untyped | 0xFF | invalid — must be typed first |
| 7 | implicitly declared function | 0x17 | shares 5's code |
| 8 | label, defined | 0x1E | |
| 9 | label, referenced only | 0xFF | invalid |
| 10 | keyword | 0xFF | invalid |
| 11 | `typedef` | 0x18 | |
| 12 | register variable | 0x21 | has a value |
| 13 | struct tag | 0x19 | |
| 14 | union tag | 0x1A | |
| 15 | enum tag | 0x1B | |
| 16 | struct member | 0x26 | value **and** field bytes |
| 17 | union member / bit field | 0x27 | value **and** field bytes |
| 18 | enum constant | 0x24 | has a value |
| 19 | stack parameter | 0x20 | has a value |
| 20 | register parameter | 0x22 | has a value |

The two thresholds in `dbgsym1()` make the code space meaningful:

* `code >= 0x1F` → a **value word** follows (frame offset, static offset,
  register number, argument offset, enum value, member offset);
* `code >= 0x26` → **two field bytes** (width, bit offset) precede it —
  and 0x26/0x27 are exactly the two member classes;
* `code < 0x18` → the name is written with `putname()` (which appends
  `_`), i.e. exactly for classes 3, 4, 5 and 7, the four with external
  linkage. Everything else uses `putstring()`.

This table is therefore the third independent fixing of cc0's storage-class
numbering, after the two jump tables of §4.1 and §4.4.

## 30.4 The debug-symbol grammar, writer side [V]

Not a table, but it belongs with §30.1-30.3. Every one of `dbgsym`'s
records is a **tag 0x1B (27)** whose payload begins with a debug kind byte.
cc0 writes four kinds:

| Kind | Written by | Payload |
|---:|---|---|
| 0x12 | `dbgbody()` 0x001BD8 | `w` member count, then that many nested symbol bodies |
| 0x13 | `dbgbody()` 0x001B9E | `w` 0, `s` tag name — a *reference* to a tag described elsewhere |
| 0x1C | `dbgfile()` 0x00155C | `w` line, `s` file name, `b` 0, `w` 0 |
| 0x1D | `dbgstmt()` 0x00163C | `w` line, `b` `'{'`/`'}'`/`';'`, `b` 0, `b` 0, `w` 0 |

and an ordinary **symbol body** (no leading kind byte of its own — the
class code from §30.3 *is* its first byte):

```
    b   classmapb[s_class]                     0x15 .. 0x27
    w   line
   [b   s_fwidth, b s_foff]                    only if the class code >= 0x26
   [w   s_value]                               only if the class code >= 0x1F
    s   name                                   putname() for 0x15..0x17,
                                               putstring() otherwise
  --- the rest only under variant[2] & 8; otherwise `b 0, w 0' ---
    per derivation cell, outermost first:
    b   tlmapb[t_kind],  w  size of that level
    b   typemapb[type],  w  size
   [struct/union/enum: kind 0x12 body or kind 0x13 reference]
```

Kind 0x12 matches, field for field, the `| 0x12 | struct/union body | w
member count, then that many nested tag-27 bodies |` line in
`../CC3/intermediate-format.md`, read from the *reader*. Two independent
descriptions of the same record, and they agree.

**§7's caution stands and is now explained.** §7 warns against reading
the byte 0x1C written immediately after tag 0x1B at 0x001560 as "cc0 emits
tag 28". It is not a tag; it is this grammar's *kind* byte for a file name.

`dbgsym1()` also contains a **dead instruction**: `cmpi.w #$1c, d7` at
0x001A08, whose condition codes nothing consumes. It sits between the two
string writers, so the source presumably once had a three-way choice
there.

## 30.5 `0x00A24A`, 14 longs — dumped, confirming §4.4 [V]

§4.4 derived the arms from the strings; here is the table itself,
index `s_class - 5`, bound `cmpi.w #$d` at 0x000FA6.

| class | arm | result |
|---:|---|---|
| 5 | 0x00101C | *(no warning)* |
| 6, 7, 9, 10 | 0x000FFC | `"variable"` |
| 8 | 0x001014 | `"label"` |
| 11 | 0x00100C | `"type definition"` |
| 12 | 0x001004 | `"register variable"` |
| 13..18 | 0x00101C | *(no warning)* |

Note that the *default* arm — a class below 5 or above 18 — is 0x000FFC,
i.e. `"variable"`, not silence. `notused()` is only ever called on
function-scope symbols, so classes 1 and 12 do reach it and class 1 gets
`"variable"` through the default.

## 30.6 `0x00A282`, 11 longs — decoded (was **[I]** in §4.5) [V]

*Count:* 11 — `subq.w #$8` then `cmpi.w #$a` at 0x001A2C, so classes
8..18. *Index:* `s_class - 8`, in `dbgsym1()` at 0x001A24.

Reached only when `s->s_type == 0`, i.e. for a symbol that *is* a tag and
therefore has no type of its own. Its job is to invent one:

| class | arm | sets the type to |
|---:|---|---|
| 8 (label) | 0x001A52 | 0 |
| 9..12 | 0x001A58 | `icerror(..., 316)` |
| 13 (struct tag) | 0x001A42 | 13 = `struct` |
| 14 (union tag) | 0x001A4A | 15 = `union` |
| 15 (enum tag) | 0x001A4E | 17 = `enum` |
| 16, 17 | 0x001A58 | `icerror(..., 316)` |
| 18 (enum constant) | 0x001A52 | 0 |

This is a **fourth** independent fixing of classes 13/14/15 as struct,
union and enum tag — it maps each straight onto its own complete type
code.

## 30.7 `0x00A2AE`, 3 longs — decoded (was **[I]** in §4.5) [V]

*Count:* 3 — `cmpi.w #$2` at 0x001DC4. *Index:* `tl->t_kind`, in
`declcheck()`.

| kind | arm | checks |
|---:|---|---|
| 0 pointer | 0x001E4C | clears both flags |
| 1 function | 0x001E1E | "function cannot return a function", "cannot declare array of functions" |
| 2 array | 0x001DDC | "function cannot return an array", "bad flexible array declaration" |

§4.5 said this "confirms that only kinds 0..2 reach that point, i.e. that
`unflex()` has already removed kind 3". **That inference is wrong and is
withdrawn.** The bound is `bhi` to the loop tail, so a kind-3 cell reaches
the switch and is silently *skipped* — no checks are applied to a flexible
array layer at all. `unflex()` runs inside `binop()`, on expression
operands; it has nothing to do with declarations, and a declaration's
kind-3 cell is still kind 3 here.

## 30.8 The four search switches in this range, dumped [V]

All four obey the structural rule in `BRIEF.md`: **the last slot's key is
a duplicate of slot 0's and its target is the `default` arm.** Every one
of them does, which is a clean four-for-four check of that rule.

### 0x00A2BA — `expect()`, 10 slots / 9 cases (site 0x00242A)

Confirms §5.1 exactly. Keys 0x38 `:`, 0x3D `,`, 0x66 `;`, 0x6A `{`,
0x6B `}`, 0x6D `]`, 0x6E `(`, 0x6F `)`, 0xB0 `while`; slot 9 repeats key
0x38 and targets 0x00248A, the `"{Something}"` default. `expect()` also
special-cases an unexpected `)` *before* the switch and reports
`missing "("`.

### 0x00A2F6 — the postfix chain, 7 slots / **6** cases (site 0x00259A)

| key | | arm |
|---:|---|---|
| 0x39 | `++` | 0x002848 |
| 0x3A | `--` | 0x002848 *(shared)* |
| 0x64 | `.` | 0x002654 |
| 0x65 | `->` | 0x002654 *(shared)* |
| 0x6C | `[` | 0x0025F4 |
| 0x6E | `(` | 0x0025B4 |
| *(0x39 again)* | | 0x002872 = the precedence climb |

§5.2 called this "7 entries" and listed six keys plus a default, which is
right. What is new is that the **default arm is the binary-operator loop**:
the postfix dispatch is the head of `expr()`'s single loop and every
binary operator branches back to it.

### 0x00A320 — primary / unary, 15 slots / **14** cases (site 0x002AA0)

| key | | arm |
|---:|---|---|
| 0x01 | int literal | 0x002ABE |
| 0x02 | long literal | 0x002AD6 |
| 0x03 | floating literal | 0x002AF8 |
| 0x15 0x16 0x19 0x35 | `-` `*` `&` `~` | 0x002DB8 *(one shared arm)* |
| 0x36 | `!` | 0x002D94 |
| 0x39 0x3A | `++` `--` | 0x002DF2 *(shared)* |
| 0x44 | `sizeof` | 0x002D32 |
| 0x6E | `(` | 0x002BC4 |
| 0x70 | identifier | 0x002B32 |
| 0x73 | string | 0x002B2A |
| *(0x01 again)* | | 0x002E0E = `"error in expression syntax"` |

`!` having its **own** arm rather than sharing the unary arm is the thing
to notice: that arm does not build a `!@` node, it builds `x == 0`.

### 0x00A422 — the leaf writer, 10 slots / **9** cases (site 0x0040D0)

Keys 1, 2, 3, 5, 6, 7, 8, 9, 0x43, then 1 again → default 0x004180.
Arms: 1 and 7 share 0x0040EC; 5, 6, 8 and 9 share 0x00410E; 2 → 0x0040F2,
3 → 0x004100, 0x43 → 0x00415A. Confirms §5.4, and pairs the int constant
with the register leaf (both are a bare word) and the four
static/extern/auto/arg leaves with each other.

## 30.9 The register allocation pool — read out of `allocreg()` [V]

Not a table in DATA, but the constants that `../GUIDE.md`'s
prologue-reading rule was inferred from, now read off the allocator
itself (0x00029A).

| | pointers | scalars |
|---|---|---|
| first mask bit tried | 0x2000 = `a5` | 0x0080 = `d7` |
| first number returned | 2 | 8 |
| last number allowed | 4 | 12 |
| registers, in order | `a5 a4 a3` | `d7 d6 d5 d4 d3` |

The numbers are indices into cc3's `regname[]` (`a7 a6 a5 a4 a3 a2 a1 a0
d7 d6 d5 d4 d3 d2 d1 d0`), so 2 = `a5` … 4 = `a3` and 8 = `d7` … 12 =
`d3`. The mask bits are ordinary `movem` bits and the walk is `asr.w #1`.
**That number, not a 68000 register number, is what a leaf node of kind 7
carries in `e_left`.**

Three rules fall out that were not previously written down:

* a `register` request is honoured only for a **plain scalar of type 1..9**
  (`s_type > 9` → refuse, 0x0002C2) or a **pointer** (`t_kind != 0` →
  refuse, 0x0002AE). `register float`, `register double`,
  `register struct`, a register array and a register function all become
  autos, with `"identifier %s not bound to register"` under
  `variant[0] & 2`.
* allocation is **first fit over the live mask**, not a running counter,
  and `savelocals()`/`restlocals()` (0x000160 / 0x00019C) push and pop the
  mask at every block boundary — so **register allocation is block scoped
  and sibling blocks reuse the same physical registers.**
* the frame offset word (BSS 0x00BCF6) is **negative and decreasing**, is
  rounded down to even after each allocation, and the "auto %s is not
  addressible" test is `framesize >= 0`, i.e. it fires only on wrap past
  −32768.

## 30.10 Structure member layout — read out of `bitalign()` [V]

`bitalign()` (0x0004F2) is passed a **bit** offset and returns the bit
offset at which the next member starts. The whole alignment rule of this
compiler is two lines:

| base type | alignment |
|---|---|
| `sizetab[type] == 1` (`char`, `unsigned char`) | 8 bits |
| everything else, **including a pointer member forced to size 4** | 16 bits |

and for a bit field:

* a derivation list is `"non scalar field"`;
* `8 * sizetab[type] > 16` is `"bad base type for field"`, so the base type
  must be one or two bytes;
* `8 * sizetab[type] < width` is `"field too wide"`;
* the field is packed into the current byte (size 1) or word (otherwise)
  if it still fits, else the offset is rounded up.

`declcheck()` then splits the bit offset: `s_value = bitoff >> 3` (the
byte offset, with `"member %s is not addressable"` above 32767) and
`s_foff = bitoff & 7`. So a member's byte offset and its bit offset are
stored separately, and the *bit* offset never leaves cc0 except in a debug
record and in a `Field` node.

## 30.11 The `Field` node's right half [V]

A bit-field access is a node with `e_op = 0x43`, `e_type` copied from its
child, `e_left` the child — and `e_right` is **not a node**. Its first two
bytes are the width and the bit offset, written at 0x002830 and 0x00283A:

| Offset in the node | | |
|---|---|---|
| +0x10 | `char` | field width in bits, from `SYM.s_fwidth` |
| +0x11 | `char` | bit offset within the byte, from `SYM.s_foff` |
| +0x12, +0x13 | | unused |

That is why `fixtree()` skips the right-child recursion when
`e_op == 0x43` (0x0006C8) — recursing into it would be recursing into two
packed bytes.

## 30.12 SYM, completed

The two bytes the first pass carried as `s_pad12[2]` **[I]** are

| Offset | Field | Evidence |
|---|---|---|
| +0x12 | `s_fwidth` — bit-field width, 0 for a non-field member | written in `declcheck()` 0x0021CC, read by `dbgsym1()` 0x0019CA, by `findmember()`'s ambiguity test 0x001254, and by `expr()`'s member arm 0x002830 |
| +0x13 | `s_foff` — bit offset within the byte, 0..7 | written 0x0021DE, read 0x0019DA, 0x001244, 0x00283A |

`s_flags` (+0x11) is also now complete:

| Bit | Meaning | Set at |
|---:|---|---|
| 0x01 | `readonly` — OR-ed in from the declaration's adjective word | `declcheck()` 0x0020CA |
| 0x02 | `alien` — ditto; also forces `s_seg = 8` | same |
| 0x04 | referenced | `symnode()` 0x003B5C, `dbgbody()` 0x001B98, `implicit()` 0x001314, 0x0045CA, 0x00785C |
| 0x08 | member of a *named* tag body | `structbody()` 0x004DC6, 0x004F18; read only by `memberwarn()` |
| 0x20 | a debug record has already been emitted | `dbgflush()` 0x0018E6 |

## 30.13 Additions to §7 — the record skeleton of a function [V]

Complementary to §20.5. `funcbody()` (0x000C1A) writes a function as

```
    tag 10   w 0, w 0                 initautos()   0x000118
    tag 23   b 0                       code segment
    tag 4|5  s name_                   the function's own label
    tag  7                             prolog
    tag 15   <expr>                    reg = arg, once per register parameter
    tag 27   ...                       debug symbols, function then parameters
    tag 27   kind 0x1D '{'             debug block open
    tag 10   w frame, w mask           putautos(), and again after every
                                       declaration that changes either
             ...statements...
    tag  2   w retlabel                the epilogue label
    tag 27   kind 0x1D '}'             debug block close
    tag  8                             epilog
```

So cc0 emits **tags 7, 8, 10 and 11**, three of the five that
`../CC3/intermediate-format.md` notes have no assembly path in cc3, plus
tag 2 and tag 25. The conclusion that file left open — "those five
records evidently do not occur in the stream cc3 is normally fed" — is now
settled from the writer's side: they occur in **cc0's** output and cc1
consumes and replaces them, so cc3, which is fed cc1's output, never sees
them.

Two more writer-side facts:

* **the autos record is not "the" autos record.** `putautos()` (0x00048E)
  emits one every time the frame size or register mask changes, which is
  after every declaration and at every block exit. And it writes
  **−framesize**, because cc0 keeps the offset negative.
* **external names get their trailing `_` from cc0.** `putname()`
  (0x007ACC) writes the name, then `'_'`, then the NUL, and it is used by
  `putsymlabel()` (tags 4 and 5), by the `.comm` record and by the three
  external classes in a debug record. The `main_` in `disk2/CRTS0.S` is
  cc0's doing, not the assembler's.
* **`putseg()` / `setseg()` chooses the segment from two things only**:
  whether there is an initialiser, and whether `readonly` was given.
  initialised → 4 (data); uninitialised → 5 (bss); `readonly` → 2 (pure),
  either way. Under `variant[1] & 0x20` an uninitialised class-4 object is
  emitted as a tag-25 `.comm` instead.

## 30.14 Two more `variant` bits, read; and one withdrawn [V]

Complements §20.8.

| Bit | Site | Effect |
|---|---|---|
| `variant[0] & 0x01` | 0x000F86 | `"%s %s is not used"` for **register variables only** |
| `variant[0] & 0x02` | 0x000F78, 0x000220, 0x0003B6 | the same warning for **every** identifier, and `"identifier %s not bound to register"` |
| `variant[0] & 0x10` | 0x002722 | `memberwarn()` — the portability check on every `.`/`->` |
| `variant[1] & 0x20` | 0x000AAC | emit an uninitialised external as `.comm` (tag 25) rather than a labelled bss block |
| `variant[1] & 0x40` | 0x0076D4 → 0x007BD6 | **suppress every diagnostic**: the shared formatter returns immediately |
| `variant[2] & 0x04` | 0x001542, 0x0015F4, 0x0016AE | debug **line/statement** markers (kinds 0x1C and 0x1D), including the `';'` form |
| `variant[2] & 0x08` | 0x001720, 0x001A6C | add the **type chains** to a debug symbol, and describe plain `extern`s |
| `variant[2] & 0x10` | eleven sites in 0x001528..0x001806 | emit debug **symbols** at all |

The first pass listed `variant[0] & 0x10` at 0x002722 as **[I]** "in the
postfix/member parser"; it is the `-VS` structure-portability check.
`variant[1] & 0x40` at 0x0076D4 was **[I]**; the site it feeds is the
diagnostic printer's first instruction.

## 30.15 BSS and DATA addresses closed by this pass

| Address | Size | What |
|---|---:|---|
| BSS 0x00BCF2 | 4 | `lsaves` — the block-nesting save stack |
| BSS 0x00BCF6 | 2 | `framesize`, negative and decreasing |
| BSS 0x00BCF8 | 2 | `regmask` |
| BSS 0x00BCFA | 2 | `maxframe` — last frame size written |
| BSS 0x00BCFC | 2 | `maxregs` — last mask written |
| BSS 0x00BE4E | 2 | the value of an **int or character** literal (§30.16) |
| BSS 0x00BF66 | 4 | `curfunc` |
| BSS 0x00BF6A | 2 | `retlabel` |
| BSS 0x00D2FA | 2 | **`labelno`** — the label counter, `++` at 0x007A7A. This is the word §8 records as "cleared by `main()` and not identified". |
| DATA 0x00AB58 | 2 | `dbgfileflag`, initialised to **0xFFFF** — §6 called 0x00AB58 "a file record emitted flag", which is right; the −1 initial value is what makes the first `dbgfile()` call emit |
| DATA 0x00AB5A | 2 | `dbgline` — §6's "last line emitted", confirmed |

`0x00BA46` (`curseg`) and `0x00BDCC`..`0x00BE4B` were reached
independently here and by the 0x002E60 pass; see §20.6. Of that hole,
0x00BDCE and 0x00BE4A are still open — 0x00BE4A is written at 0x005C28 in
the lexer and read at 0x005C1E, so it belongs to the `#`-line handler.

## 30.16 `iconval` and `lconval` are two different words [V]

The global block in `cc0.c` describes 0x00BE50 as "value of an integer
literal". Refine: `unary()`'s literal arms read **0x00BE4E as a word** for
token 1 (an int or character constant, 0x002ABE) and **0x00BE50 as a long**
for token 2 (a long constant, 0x002AEE), and the eight bytes at 0x00BE54
for token 3. All three are written by the number scanner (0x0063BE,
0x006348) and 0x00BE4E is also written by the character-constant path at
0x005C7C. So the lexer keeps the int value and the long value in separate
words, and the node kind chosen by `unary()` decides which is read.

---

# Section 30 — tables decoded from TEXT 0x00593C..0x007DA7

The third pass over CC0.PRG covered the lexer, the statement parser, the
record-stream primitives and the diagnostic printer. Every count below was
taken from the indexing site's own bound and then confirmed by tiling, exactly
as §0 requires. The record-tag inventory this section supports is in
[`record-writer.md`](record-writer.md).

## 30.1 The three debug-record maps — §6's `[I]` byte tables, now decoded [V]

§6 listed three byte tables in the debug-record emitter as "read with a
computed index, **[I]**". All three are read by the tag-27 writer at
0x00196A..0x001B46, and each is a **map from a cc0 code onto a cc3
`typename[40]` code**. Decoding them is what settles the tag-28 question
(see `record-writer.md` §2).

### `dbgtype[20]` — DATA 0x00AB5C, 20 bytes

*Count:* 20 — the table runs from 0x00AB5C to 0x00AB6F inclusive and
0x00AB70 is the next table (below); the largest cc0 type code is 18, plus
index 0 and one spare, so 20 slots exactly tile it.
*Index:* the cc0 type code, `-$2(a6)` at 0x001AE0, taken from `s_type`.
*Value:* the type byte cc3's `dbtread` reads; `0xFF` is fatal
(`icerror2(336)`).

```
    00 01 02 03 04 05 06 FF 07 08 09 0A 0B 0C 0C 0D 0D 0E 0E 00
```

| cc0 type | value | cc3 `typename[]` |
|---:|---:|---|
| 1 `char` | 0x01 | `char` |
| 2 `uchar` | 0x02 | `uchar` |
| 3 `short` | 0x03 | `short` |
| 4 `ushort` | 0x04 | `ushort` |
| 5 `int` | 0x05 | `int` |
| 6 `uint` | 0x06 | `uint` |
| **7 pointer** | **0xFF** | **invalid** — a pointer is a *derivation*, never a base type here |
| 8 `long` | 0x07 | `long` |
| 9 `ulong` | 0x08 | `ulong` |
| 10 `float` | 0x09 | `float` |
| 11 `double` | 0x0A | `double` |
| 12 `void` | 0x0B | `void` |
| 13, 14 struct | 0x0C | `struct` |
| 15, 16 union | 0x0D | `union` |
| 17, 18 enum | 0x0E | `enum` |
| 19 | 0x00 | the "plain" chain terminator |

The complete/incomplete pairs collapse, exactly as `etype()` collapses them.

### `dbgderiv[4]` — DATA 0x00AB70, 4 bytes

*Count:* 4 — there are four `TLIST.t_kind` values and the fifth byte
(0x00AB74) is the next table's index 0.
*Index:* `TLIST.t_kind`, read at 0x001A96.
*Value:* `0F 10 11 FF`.

| kind | value | cc3 `typename[]` |
|---:|---:|---|
| 0 pointer | 0x0F | `ptr` |
| 1 function | 0x10 | `func` |
| 2 array | 0x11 | `array` |
| **3 flexible array** | **0xFF** | invalid — `icerror2(329)`; `unflex()` is expected to have removed it |

### `classmap[22]` — DATA 0x00AB74, 22 bytes

*Count:* 22 — 0x00AB74..0x00AB89, and 0x00AB8A is the string
`"bad value in debug on line %d"`. `(0xAB8A − 0xAB74) / 1 = 22`, which covers
storage classes 0..21.
*Index:* `SYM.s_class`, read at 0x00197E.
*Value:* the class byte of a tag-27 record; `0xFF` is `icerror2(283)`.

```
    FF 1F 23 15 16 17 FF 17 1E FF FF 18 21 19 1A 1B 26 27 24 20 22 00
```

| class | value | cc3 `typename[value]` | what it therefore is |
|---:|---:|---|---|
| 0 | 0xFF | — | untyped, never emitted |
| 1 | 0x1F | `auto` | auto |
| 2 | 0x23 | `static` | block-scope static |
| 3 | 0x15 | `static` | file-scope static |
| 4 | 0x16 | *(NULL)* | **external definition** — the only class `putlabel` emits as tag 4 |
| 5 | 0x17 | `extern` | declared, no storage here |
| 6 | 0xFF | — | untyped parameter name |
| 7 | 0x17 | `extern` | implicitly declared function |
| 8 | 0x1E | `label` | defined label |
| 9 | 0xFF | — | label used but not defined |
| 10 | 0xFF | — | keyword |
| 11 | 0x18 | `typedef` | typedef |
| 12 | 0x21 | `register` | register variable |
| 13 | 0x19 | `struct` | struct tag |
| 14 | 0x1A | `union` | union tag |
| 15 | 0x1B | `enum` | enum tag |
| 16 | 0x26 | *(≥ 0x26: a bit-field triple)* | struct member |
| 17 | 0x27 | *(≥ 0x26)* | union member / bit field |
| 18 | 0x24 | *(≥ 0x1F: a value word)* | enum constant |
| 19 | 0x20 | *(≥ 0x1F)* | parameter on the stack |
| 20 | 0x22 | `register` | parameter in a register |
| 21 | 0x00 | *(plain)* | — |

**This is the independent confirmation of cc0's storage-class numbering**, and
it pins the six classes the earlier passes could only mark `[S]`: 3, 4, 5 and 7
are the four flavours of "not local", 16/17 are the two member classes and 20
is the register-parameter class. It agrees with the class list in `cc0.c`'s
PART P1 in every entry.

### `0x00A282` — 11 longs, the class → synthesised type dispatch [S]

*Count:* 11 — `subq.w #$8` then `cmpi.w #$a / bhi` at 0x001A2A, so classes
8..18. *Index:* `s_class - 8`. Reached only when `s_type` is 0.

| class | arm | effect |
|---:|---|---|
| 13 | 0x001A42 | type := 13 (struct) |
| 14 | 0x001A4A | type := 15 (union) |
| 15 | 0x001A4E | type := 17 (enum) |
| 8, 18 | 0x001A52 | type := 0 |
| 9-12, 16, 17 | 0x001A58 | `icerror2(316)` |

So §6's remaining `[I]` byte tables and one of its two `[I]` jump tables are
now accounted for; only `0x00A2AE` (3 longs, the declaration checker's
`t_kind` switch) is still unread.

## 30.2 Five sparse switches dumped and confirmed [V]

All five were listed in §5 with counts taken from each site's `move.w #N, d1`.
They have now been **read out of DATA entry by entry**, and every one shows the
`doswitch()` sentinel: *N+1 slots, the last key a duplicate of the first, its
target the `default` arm*. That is five more independent confirmations of the
structural guarantee in `../BRIEF.md`.

### `0x00A422` — 10 slots, 9 real cases: `outexpr()`'s leaf writer

*Site:* 0x0040D0, `move.w #$9, d1`. *Index:* the node's `e_op`.

| key | arm | what it writes |
|---:|---|---|
| 1 `Icon` | 0x0040EC | `w` value |
| 2 `Lcon` | 0x0040F2 | `l` value |
| 3 `Dcon` | 0x004100 | 8 raw bytes |
| 5 `Lid` | 0x00410E | `w` offset, `b` segment, `w` label |
| 6 `Gid` | 0x00410E | `w` offset, `b` segment, `s` name + `_` |
| 7 `Reg` | 0x0040EC | `w` register number |
| 8 `Aid` | 0x00410E | `w` frame offset |
| 9 `Pid` | 0x00410E | `w` frame offset |
| 0x43 `Field` | 0x00415A | `b`, `b`, then **one** child |
| *(dead key 1)* | 0x004180 | **default: an operator — both children** |

### `0x00A58A` — 17 slots, 16 real cases: the lexer's dispatch

*Site:* 0x005ABC. *Index:* `chartok[c]`, already stored in `token`.

`0x14 +` → 0x005D40 · `0x15 -` → 0x005D58 · `0x17 /` → 0x005CA6 ·
`0x19 &` → 0x005E12 · `0x1A |` → 0x005E2A · `0x2A >` → 0x005DB4 ·
`0x2D <` → 0x005D86 · `0x36 !` → 0x005DFA · `0x45 =` → 0x005DE2 ·
`0x64 .` → 0x005E42 · `0x67 #` → 0x005AF6 · `0x68` illegal → 0x005AD8 ·
`0x69` white space → 0x005AE8 · `0x70` identifier → 0x005E90 ·
`0x71` digit → 0x005E8C · `0x72` `'` → 0x005C6A · *(dead key 0x14)* →
default 0x005F44.

**`0x73` (`"`) is deliberately absent** — a string literal falls through to the
default arm, whose only job is the compound-assignment fold, so `token` is left
at 0x73 and the *parser* reads the body. That is why `skipjunk()` (0x00601A)
exists at all.

### `0x00A5F0` — 17 slots, 16 real cases: `\`-escapes

*Site:* 0x0060AC. *Index:* the character after the backslash.

`\n`(0x0A, a line splice) → 0x0060C6 · `0`..`7` → 0x0060EC (up to **three**
octal digits) · `a` → 7 · `b` → 8 · `f` → 12 · `n` → 10 · `r` → 13 ·
`t` → 9 · `v` → 11 · *(dead key 0x0A)* → default 0x006138, which returns the
character itself. **There is no `\x`.**

### `0x00A656` — 16 slots, 15 real cases: the statement dispatcher

*Site:* 0x006E6E. *Index:* `token`.

| key | arm | | key | arm |
|---:|---|---|---:|---|
| 0xFFFF EOF | 0x006E8A | | 0xAB `if` | 0x007046 |
| 0x66 `;` | 0x006E9C | | 0xAC `return` | 0x0074E0 |
| 0x6A `{` | 0x006EA6 | | 0xAD `switch` | 0x0071F0 |
| 0x70 identifier | 0x007642 | | 0xAE `continue` | 0x006F42 |
| 0xA6 `default` | 0x006FBE | | 0xAF `for` | 0x0073B8 |
| 0xA7 `do` | 0x0070BE | | 0xB0 `while` | 0x007178 |
| 0xAA `goto` | 0x00700E | | 0xB1 `break` | 0x006F14 |
| | | | 0xB2 `case` | 0x006F66 |
| *(dead key 0xFFFF)* | default 0x007668 — an expression statement | | | |

### `0x00A6B6` — 4 slots, 3 real cases: `report()`'s conversions

*Site:* 0x007C92. *Index:* the character after `%`.

`d` → 0x007CAC (`printf("%d", *(short *)ap)`, `ap += 2`) ·
`p` → 0x007CD8 (`printf("%lx", *(long *)ap)`, `ap += 4`) ·
`s` → 0x007CC4 (`printf("%s", *(char **)ap)`, `ap += 4`) ·
*(dead key `d`)* → default 0x007C70, which prints the character itself — so
`%%` prints `%` and any unknown conversion prints its own letter.

**`%p` is a long printed as lower-case hex**, not a pointer conversion. That is
why `icerror`'s output is a bare hex number.

## 30.3 The switch-collection block — not a static table, but the shape the tag-17 record is built from [V]

`xalloc`'d per `switch` in `statement()` (0x007284) and `free`'d after the
record is written; grown 32 cases at a time by `addcase()` (0x0078DE).

| Offset | Field | Notes |
|---|---|---|
| +0x00 | `w_ncase` | cases collected so far |
| +0x02 | `w_deflab` | 0 until `default:` is seen; then the *break* label if none |
| +0x04 + 4i | `c_label` | the case's label number |
| +0x06 + 4i | `c_value` | the case constant |

**In memory a case is (label, value); on the wire the tag-17 record writes
(value, label)** — 0x00735A writes `+6+4i` first and 0x007376 writes `+4+4i`
second. cc3's dumper prints `%d\tL%d` in that order, so the two sides agree;
but a decoder that follows the in-memory order would swap every pair.

## 30.4 BSS and DATA closed by this pass [V]

| Address | Size | What | How known |
|---|---:|---|---|
| 0x00BA46 | 2 | `curseg`, the current output segment; `main()` seeds it with −1 | `setseg()` 0x007A92 |
| 0x00BB44 | 4 | `stdout` — **where every diagnostic goes** | `report()` 0x00804C, 0x007C70 |
| 0x00BB5E | 4 | `stderr` — used only by `usage()` | 0x0008FC |
| 0x00BCFE | 64 | `srcfile[]`, from the cpp `#` line; cap is the literal `cmpa.l #$bd3d` at 0x005BCC, so 63 chars + NUL, and `lexeme` begins at 0x00BD3E | 0x005BC0, 0x007C02 |
| 0x00BE4A | 2 | `modulewritten` — 0 until the tag-24 record has been written | 0x005C1E |
| 0x00BE4E | 2 | `iconval`, the value of an `int`/character literal (`lconval` at 0x00BE50 is the `long` one) | 0x005C7C, 0x0063BE |
| 0x00D2FA | 2 | `labelno`, the label counter; `++` at 0x007A7E, cleared by `main()` | 0x007A7A |

Together with the frame words at 0x00BCF2..0x00BCFD (named in `cc0.c`'s
PART P1) that closes **the whole of §8's "0x00BCF2-0x00BD3D 76 b"** hole, and
two of the three items §8 lists as set-but-unidentified by `main()`.

## 30.5 Four more `variant` bits, read [V]

| Bit | Site | Effect |
|---|---|---|
| `variant[0] & 0x08` | 0x007702 | enables `"risky type in truth context"` in `truthcheck()`. **The variant map in `cc0.c` attributed this to "the diagnostic printer"; that is wrong** — the printer is 0x007BCE. |
| `variant[0] & 0x40` | 0x006398 | enables `"constant \"%s\" promoted to long"` in `number()` |
| `variant[1] & 0x01` | 0x0076D4 | enables `"constant used in truth context"` |
| `variant[1] & 0x40` | 0x007BD6 | **silences every diagnostic**, fatal ones included. This is the *same bit in the same byte* as cc3's `0x514B` bit 6, so the "shut up" switch is one convention across the passes. |

## 30.6 Addition to §7 — the tag inventory is 24 tags, not 17

§7 lists the constant tags as "1, 2, 3, 5, 6, 7, 8, 10, 11, 13, 17, 18, 19,
20, 23, 25 and 27". Enumerating all 54 `putbyte` call sites gives **24** tags:
`1 2 3 4 5 6 7 8 10 11 13 14 15 16 17 18 19 20 21 22 23 24 25 27`.

* **tag 24 (module name)** is missing from §7 — written at 0x005C44, once per
  translation unit, from the first `#` line, with the name produced by
  `modulename()` (0x0063D6);
* **tag 4 (global label)** is missing because it is not a constant: 0x000E1E
  writes `s_class == 4 ? 4 : 5`;
* tags **14, 15, 16, 18, 21, 22** come through `outrecord()`.

Tags **0, 9, 12, 26, 28 and 29 are never written by cc0.** Full payload table
and the reader-side comparison: [`record-writer.md`](record-writer.md).

## 30.7 Note on §6's `0x00AB58`

§6 correctly says 0x00AB58 and 0x00AB5A "are not a table: two scalars". Both
are now named from the code that uses them: **0x00AB58 is `dbgfileflag`**,
initialised to −1 and tested `cmpi.w #$ffff` at 0x00154A to mean "no file
record emitted yet", and **0x00AB5A is `dbgline`**, the last line number put in
a debug record (0x0015C0, 0x001634, 0x0019B0).
