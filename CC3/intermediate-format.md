# The record stream that cc3 reads

Recovered from `CC3.PRG` by reading, instruction by instruction, its record
loop (`translate`, TEXT 0x00021C) and every handler it dispatches to. As of
this pass **all 35 functions of cc3 proper (TEXT 0x000110–0x00181F) have been
read**, including the expression emitter, so the format description below is
no longer partial.

## Correction log

Keep this. The reasoning that went wrong is part of the result.

> **1. "the cc2 → cc3 intermediate file" — withdrawn, then restated.**
> An early version called this cc2's output; a second version retracted that
> and left the writer unidentified, on the grounds that cc3's tags are
> front-end shaped (`prolog`, `switch body`, `return expression`). Then
> running cc3's own dump mode over cc1's output produced a clean 390-line
> dump — no `bad op`, no `unexpected EOF` — so cc1's output is cc3-readable.
>
> **2. Refinement from actually reading the handlers.** cc1-readability is
> real but it is not the whole picture. Tag 12 carries a *complete 68000
> instruction*: an opcode index into a 137-entry mnemonic table plus operands
> in 68000 effective-address encoding. Tag 10 carries a frame size and a
> register save mask. Tag 23 selects an assembler section, tag 6 emits
> `.blkb`, tag 20 emits `.even`, tag 25 emits `.comm`. Those are
> code-generator output, not front-end output. Meanwhile the six
> expression-carrying tags cannot be turned into assembler at all: cc3 prints
> them as an indented debug tree and **does not even test the emit flag**
> while doing so.
>
> So the honest statement is: **one tag space, two populations.** cc3's
> production input is the machine-level population (that is what its assembly
> path handles); the expression population belongs to an earlier stage, and
> cc3 renders it as a debug dump. Which pass writes which record is *not*
> established by reading cc3 — only that cc3 accepts both.
>
> **4. The writer is identified — from the writer's side.** CC0.PRG has now
> been read, and **cc0 writes the record stream cc3 reads**: tags 0x15/0x16
> are the only ones it gives a word payload, matching cc3's `jump if true` /
> `jump if false`, and cc0's operator codes are cc3's `opname[]` index plus
> 0x14 (which is why 0x41/0x42/0x43 come out as Cast/Conversion/Field). So
> point 2's "one tag space, two populations" stands, and the expression
> population's writer is cc0. cc2 and cc3 are **alternative back ends over
> one stream**, not a chain.
>
> Note what is *not* claimed: cc0 was not shown to emit **tag 28**. The 0x1C
> byte at cc0 0x001560 is payload of tag 0x1B, not a tag. cc3's leftover name
> for tag 28 remains unexplained.
>
> **5. Tag 28 is now settled, and point 4's caution was right.** cc0's record
> writer has been read exhaustively — all 54 `putbyte` call sites — and the
> complete set of tags cc0 emits is
> `1 2 3 4 5 6 7 8 10 11 13 14 15 16 17 18 19 20 21 22 23 24 25 27`.
> **Tags 0, 9, 12, 26, 28 and 29 are never written.** The 0x1C byte at cc0
> 0x001560 is the *class* byte of a well-formed tag-27 record, and 0x1C indexes
> `typename[28]` = `"source file"`; the record reads
> `27, 0x1C, w line, s filename, 0x00, w 0`. Two little translation tables
> inside cc0 (DATA 0x00AB5C by type code, 0x00AB70 by derivation kind) map
> cc0's own codes onto `typename[1..0x11]` **exactly**, which is independent
> confirmation that the one-based reading of `typename[40]` above is right.
> So cc3's name for tag 28 is a leftover and nothing more. Details:
> `../CC0/record-writer.md`.
>
> **6. Two refinements to the tables below, from the writer.**
> (a) A **`Gid` name already carries a trailing `_`**: cc0 mangles C names to
> assembler names in the *front end* (`putname`, 0x007ACC), so the payload of
> tags 4, 5, 25 and of a `Gid` leaf is `<name>_\0`.
> (b) **`Field` (code 67) carries `b width` then `b bit-offset`, not
> `b base` then `b width`** — the two-byte pair in the table below is
> transposed. cc0 builds the node at 0x002816 with
> `move.b $12(a3), $10(a0)` / `move.b $13(a3), $11(a0)`, i.e. from the member
> symbol's `s_fwidth` (bit width) and `s_foff` (bit offset) in that order, and
> `outexpr` writes NODE +0x10 first. The tag-27 handler above has the same pair
> the right way round (`[b width, b shift, w offset]`), so this file is
> internally inconsistent and only the expression-stream row is wrong. In cc3
> itself the effect is a mislabelled dump line; in a decoder written from the
> row it would swap every bit field.
> (c) The **tag-17 case pairs are (value, label)** — cc0 writes the value word
> first (0x00735A) and the label second (0x007376), which is the order this
> file's handler prints them in, and the *opposite* of their order in cc0's own
> in-memory case array.
> (d) A **tag-10 frame word is written negated** (`putword(-framesize)`), and
> the record is emitted only when the frame size or register mask changes.
> (e) The **tag-20 alignment byte is always 0**, so cc3 discarding it loses
> nothing.
> (f) cc0 writes **tag 27 but never tag 26**, so the queue-and-flush pair is
> only half produced by the front end. Either cc1 inserts the flushes, or a
> cc0-only stream never prints its debug symbols. Newly sharpened open
> question.

> **3. "A dispatch-table size difference is evidence of a format
> difference" — false.** The gap between cc2's 29-entry opcode table and
> cc3's 31-entry tag table was used as evidence they read different streams.
> Two consumers of one stream need not handle the same number of tags.
>
> **4. Tag naming corrected.** Tag 12 was called `R_DATA`, tag 26
> `R_STRING`, tag 27 `R_EXPR27`, tag 10 `R_SYMBOL`, tag 6 a lexical block.
> Having read the handlers: 12 is an instruction, 26 is a *debug location*
> (flush point), 27 is a *debug symbol table entry*, 10 is the *autos*
> record, and 6 *reserves storage*.
>
> **5. `nodename[7] @0x003DC2` never existed.** It is `&tagname[13]`. A
> table invented by looking at DATA rather than at the code that indexes it.
>
> **6. Small fixes.** The tag-19 byte separator is a single space
> (0x003FD1), not a comma. The tag-20 alignment byte is read and thrown
> away — cc3 always emits `.even`. Tag 6 is not a lexical block: its word is
> a byte count and it emits `.blkb`.

## Framing

A stream of records, each introduced by a **one-byte tag**. Multi-byte
quantities are **big endian and unaligned**: cc3 reads each one a byte at a
time directly into the object (`getword` 0x00152C, `getdword` 0x001554,
`getbytes` 0x001508 for an 8-byte double). So the format is byte-order
dependent but has no alignment padding.

Strings are **NUL-terminated and unbounded in the file**; `getstring`
(0x00157C) consumes the whole string but stores only the first 127 bytes.

Dispatch is a 31-entry jump table at the very start of DATA (0x003B6E)
indexed by `tag + 1`; valid tags are −1..29, bound `cmpi.w #$1e / bhi` at
0x000276. A parallel `char *[]` at 0x003D8E gives each tag's printable name,
indexed by the tag itself.

## Records

`s` = NUL-terminated string, `b` = byte, `w` = big-endian word,
`l` = big-endian long.

| Tag | Name in table | Payload | Assembly emitted | Handler |
|---:|---|---|---|---|
| −1 | *(EOF)* | — | `unexpected EOF`, exit 2 | 0x00058E |
| 0 | — | — | rejected | 0x00059C |
| 1 | file name | `s` | `/⇥file name <s>` (a comment) | 0x00028E |
| 2 | — | `w` label | `L<n>:` | 0x00031C |
| 3 | — | — | clean end of stream | — |
| 4 | global label | `s` | `⇥.globl <s>` then `<s>:` | 0x00028E |
| 5 | static label | `s` | `<s>:` | 0x00028E |
| 6 | block | `w` size | `⇥.blkb⇥0x<n>` | 0x0003B4 |
| 7 | prolog | — | *(no assembly path — prints `⇥prolog`)* | 0x0003FE |
| 8 | epilog | — | *(no assembly path — prints `⇥epilog`)* | 0x0003FE |
| 9 | — | — | rejected | 0x00059C |
| 10 | — | `w` frame, `w` regmask | `/⇥autos⇥<n>⇥<regs>` (a comment) | 0x0011BA |
| 11 | — | `w` label | *(no assembly path — `⇥jump⇥L<n>`)* | 0x000422 |
| 12 | — | `b` opcode, N × EA | **one 68000 instruction** | 0x000F4A |
| 13 | line number | `w` | `/⇥line number <n>` (a comment) | 0x000362 |
| 14 | return expression | expression | *(debug tree only)* | 0x000578 |
| 15 | effect expression | expression | *(debug tree only)* | 0x000578 |
| 16 | switch expression | expression | *(debug tree only)* | 0x000578 |
| 17 | switch body | `w` def, `w` cnt, cnt × (`w`,`w`) | *(no assembly path)* | 0x000494 |
| 18 | initialization expression | expression | *(debug tree only)* | 0x000578 |
| 19 | initialize absolute block | `b` cnt, cnt × `b` | *(no assembly path)* | 0x0004FE |
| 20 | — | `b` alignment | `⇥.even` — **the byte is read and ignored** | 0x000474 |
| 21 | jump if true | `w` label, then expression | *(debug tree only)* | 0x000578 |
| 22 | jump if false | `w` label, then expression | *(debug tree only)* | 0x000578 |
| 23 | — | `b` segment | section directive, see below | 0x00043E |
| 24 | module name | `s` | `/⇥module name <s>` (a comment) | 0x00028E |
| 25 | — | `s` name, `w` size | `⇥.comm⇥<s>, <n>` | 0x0012B4 |
| 26 | *(empty string)* | `w` sequence | flushes queued debug symbols | 0x0003E4 |
| 27 | *(empty string)* | debug symbol, see below | commented-out symbol text | 0x0003EE |
| 28 | segment guess | — | **named but rejected** | 0x00059C |
| 29 | undefined reference | `s` | `/⇥undefined reference <s>` | 0x00028E |

Tag **28** has a name in the table but its jump slot points at the bad-tag
arm — a leftover from an earlier version of the interface.

Tags **7, 8, 11, 17, 19** have no emit-mode branch at all: their handler
prints the same non-assembler text in both modes. Since cc3's job is to
produce `as` source, those five records evidently do not occur in the stream
cc3 is normally fed.

### Segments and sections (tag 23)

The segment byte indexes `segname[11]` for the dump. For assembly,
`genival` (0x0013C8) keeps the current segment in BSS 0x005080 and prints
`endsect[cursect]` on the way out and `sectname[cursect]` on the way in,
each as `\n\t<directive>\n\n`. Both tables have **six** entries and line up
one for one with segments 0..5. `endsect[]` is six NULL pointers in 1.0.4,
so only the entering directive is ever printed.

| Segment | Name | Directive |
|---:|---|---|
| 0 | code | `.shri` |
| 1 | link | `.link` |
| 2 | pure | `.shrd` |
| 3 | string | `.strn` |
| 4 | data | `.prvd` |
| 5 | bss | `.bssd` |
| 6..10 | any, stack, alien, debug, symbol | *none — would index past the table* |

### The autos record (tag 10)

```
    w   bytes of automatic storage in the frame
    w   register mask
```

Mask bit *k* is 68000 register *k*: bits 0..7 are `d0`..`d7`, bits 8..15 are
`a0`..`a7`. (`doautos` walks `i` from 15 down to 0 testing bit 0 and
shifting right, printing `regname[i]`; `regname[]` runs `a7 a6 … a0 d7 … d0`,
so bit 0 selects `regname[15]` = `d0`.) Registers are separated by `|`.

The whole line is prefixed with `/`, the Mark Williams assembler comment
character, so it is informational.

---

# Tag 12: one 68000 instruction

```
    b     opcode          index into a 137-entry table at DATA 0x004230
    N ×   EA operand      N = itab[opcode].nargs
```

The table entry is six bytes: `char *mnemonic; char nargs; char class;`.
Count established by `muls.w #$6` at 0x000F6E plus the strings beginning at
0x004566 — (0x004566−0x004230)/6 = 137 exactly. Full transcription in
`cc3tab.h`. Neither the opcode nor the operand count is checked.

`nargs` is the only field besides the name that cc3 reads. `class` (byte +5)
is never read by cc3; the values present are 0, 8 (`.b` forms), 16 (`.l`
forms), 1 (branches, whose operand is a label) and 2 (the three `.byte`
/`.word`/`.long` data directives). It is not a clean size field —
`neg.l`, `not.l`, `clr.l`, `tst.l` carry 0 — so cc2 must use it for
something else.

Notable table facts:

* The table is laid out in fixed triples (word, byte, long), which is why
  entries **7, 19, 31, 36, 37, 38, 40 are holes** (NULL name, 0 operands):
  the non-existent `.b` forms of `adda`/`suba`/`cmpa`/`movea` and two `move`
  variants.
* Entries **117, 118, 119 are all `.long`** — three distinct string literals,
  so cc2 distinguishes three kinds of long datum that print identically.
* Entries **120 and 121 bake a register into the mnemonic**: `"dbeq\td1,"`
  and `"dbf\td0,"`. cc2 uses `d1` for the linear switch search and `d0` for
  byte-copy loops and nothing else. Both still take one operand, the branch
  target, appended after the comma. (This is directly visible in the
  disassembly of these very binaries.)
* Only 137 opcodes: no `movem` other than `movem.l`, no `dbra`, no
  `bcc`/`bcs` spelling (it is `bhs`/`blo`), no `jbsr`, no floating-point
  instructions — floats go through library calls.

## Effective-address operand encoding

Read by `iafield` (0x000FF6 — cc3's own name for it, from its diagnostic).
One 16-bit descriptor, optionally followed by a displacement and a
relocation target:

```
    w   ea
          bits 0-2   register number
          bits 3-5   68000 mode field
          bits 0-5   the full 68000 EA byte, used for the 0x38 group
          0x1000     a signed WORD displacement follows
          0x2000     a LONG displacement follows
          0x4000     a WORD label number follows        -> "L<n>"
          0x8000     a NUL-terminated symbol name follows
   [w|l  displacement]
   [w|s  relocation target]
```

Only one of `0x1000`/`0x2000` is honoured, `0x1000` first; likewise only one
of `0x4000`/`0x8000`, `0x4000` first. With neither displacement bit the
displacement is 0; with neither target bit the name is empty.

The printed forms, dispatched on `ea & 0x38` (9-entry search table at DATA
0x003C26):

| `ea & 0x38` | 68000 mode | printed |
|---:|---|---|
| 0x00 | Dn | `d<r>` |
| 0x08 | An | `a<r>` |
| 0x10 | (An) | `(a<r>)` |
| 0x18 | (An)+ | `(a<r>)+` |
| 0x20 | −(An) | `-(a<r>)` |
| 0x28 | d(An) | `<disp>(a<r>)` |
| 0x30, 0x38 | absolute / immediate | see below |
| other | — | nothing at all |

The register is printed in **octal** (`"d%o"`, `"a%o"`) — harmless, the field
is three bits. Displacements print with `%D`, Mark Williams `printf`'s long
conversion.

For the `0x30`/`0x38` group the *full* six-bit mode must be one of three
values or cc3 dies with `iafield: bad mode: %x`:

* `0x38` — absolute short
* `0x39` — absolute long
* `0x3C` — immediate; a `#` is printed first

then `<name>`, then `+` if the displacement is positive, then the
displacement if non-zero. With no name, just the displacement. Note that
`0x3A`/`0x3B` (PC-relative) are **not** representable, and that mode 6
(indexed, `d(An,Xn)`) is not representable either — `0x30` only survives
because it shares an arm with `0x38`, and any real `0x30..0x37` mode byte
hits the fatal.

---

# The expression stream

This is what tags 14, 15, 16, 18, 21, 22 carry. Read from `expr`
(0x000B0A) and `exprnode` (0x000BA6, 824 bytes, recursive).

## Record framing

```
    tag                             14 15 16 18 21 22
   [w   label]                      tags 21 and 22 only
    node                            the root, recursively
```

`expr` prints a banner line, the tree, a tab, and a closing rule:

```
return expression -----------------------------------------------
	  <root>
	    <left>
	    <right>
	----------------------------------------------------------------
```

Each banner is padded with `-` to exactly 64 columns. For tags 21/22 the
banner is `sprintf("%s to L%d", tagname[tag], label)` — so **the branch
target word precedes the tree** in the file.

**The emit flag is never tested in this path.** An expression record always
produces this dump, in both modes. That is why cc3 works as a viewer for a
stream full of expressions even when asked to emit assembly.

## Node framing

```
    w   op          operator or leaf code; 0 (Nil) ends the operand slot
    b   size        index into sizecode[14]
   [w   nbytes]     only when size == 9 (Blk)
    ...             op-specific payload
   [node]           Field only
   [node, node]     every operator
```

Printed as `<tab><indent spaces><opname> <sizecode> [(<n> bytes) ]<payload>`.
The indent is 0 at the root and grows by 2 per level.

### The shape of the tree

**Every operator node has exactly two operand slots.** A unary operator
fills the second with a `Nil` node — a single `op` word of 0, with no size
byte and no payload. That is the meaning of code 0, whose name `"Nil"` sits
in the leaf table but can never be printed, because `exprnode` returns on
`op == 0` before it looks a name up. So:

* leaf codes (1,2,3,5,6,7,8,9) — no child nodes
* `Field` (67) — exactly one child
* every other code in 20..79 — exactly two children
* `Nil` (0) — no size byte, no payload, terminates the slot

A three-operand construct is built from `?` (55) and `:` (56):
`? (cond, : (then, else))`. A call is `Call` (62) over a function operand
and a `,`-chain (61) of arguments.

### Operator/leaf code space

`op` is looked up in four adjacent ranges, only two of which have names:

| Codes | Table | Notes |
|---|---|---|
| 0..9 | `leafname[10]` @0x004A48 | `Nil Icon Lcon Dcon — Lid Gid Reg Aid Pid`; index 4 is a hole |
| 10..19 | `mdlname[10]` @0x004C9C | **all NULL**; the default arm turns these into fatal `Bad mdl: %d` |
| 20..67 | `opname[48]` @0x004A98 | the real operators; **subtract 20** to index |
| 68..79 | *(none)* | pass the range test but index past `opname[]` — undefined |
| 80..99 | `mdoname[20]` @0x004CC4 | **all NULL**; fatal `Bad mdo: %d` |
| ≥ 100 | *(none)* | `sprintf` through an uninitialised pointer — see below |

So the operator codes as they appear in the file are 20..67:

| Code | Name | Code | Name | Code | Name |
|---:|---|---:|---|---:|---|
| 20 | `+` | 36 | `\|=` | 52 | `-@` |
| 21 | `-` | 37 | `^=` | 53 | `~@` |
| 22 | `*` | 38 | `<<=` | 54 | `!@` |
| 23 | `/` | 39 | `>>=` | 55 | `?` |
| 24 | `%` | 40 | `==` | 56 | `:` |
| 25 | `&` | 41 | `!=` | 57 | `++@` |
| 26 | `\|` | 42 | `>` | 58 | `--@` |
| 27 | `^` | 43 | `>=` | 59 | `@++` |
| 28 | `<<` | 44 | `<=` | 60 | `@--` |
| 29 | `>>` | 45 | `<` | 61 | `,` |
| 30 | `+=` | 46 | `+>` | 62 | `Call` |
| 31 | `-=` | 47 | `+>=` | 63 | `&&` |
| 32 | `*=` | 48 | `+<=` | 64 | `\|\|` |
| 33 | `/=` | 49 | `+<` | 65 | `Cast` |
| 34 | `%=` | 50 | `*@` | 66 | `Conversion` |
| 35 | `&=` | 51 | `&@` | 67 | `Field` |

`+>`, `+>=`, `+<=`, `+<` are the **unsigned** comparisons — the `+` prefix
means "unsigned". `*@` is indirection, `&@` address-of, `-@` negation;
`@` marks the operand position, so `++@` is pre-increment and `@++` post.

### How the type is attached

**There is no type field on an expression node — there is a size/kind
field.** Every node, operator and leaf alike, carries one byte immediately
after its `op`, indexed into `sizecode[14]` (@0x004DC8, unchecked):

| Code | Name | Meaning |
|---:|---|---|
| 0 | `S8` | signed char |
| 1 | `U8` | unsigned char |
| 2 | `S16` | signed short |
| 3 | `U16` | unsigned short |
| 4 | `S32` | signed long |
| 5 | `U32` | unsigned long |
| 6 | `F32` | float |
| 7 | `F64` | double |
| 8 | `Ptr` | pointer |
| 9 | `Blk` | aggregate — **a word byte-count follows** |
| 10 | `Fld8` | bit field within a byte |
| 11 | `Fld16` | bit field within a word |
| 12 | `Fld32` | bit field within a long |
| 13 | `Ptb` | pointer to a bit field |

`Blk` is the only code that extends the node: a word giving the object's
size in bytes, printed `(<n> bytes) `.

The C type system proper — `struct`, `union`, `enum`, member names, array
bounds — appears **nowhere** in the expression stream. By the time an
expression reaches this form it has been reduced to machine sizes plus
signedness plus a bit-field flavour. Named types survive only in the debug
records (tag 27), which use a completely different, one-based
`typename[40]` table. *(This corrects the assumption that `expr` consumes
`typename[]` — it does not; only `dbtread` does.)*

### Leaf payloads

| Code | Name | Payload | Printed |
|---:|---|---|---|
| 1 | `Icon` | `w` | `<n>` |
| 2 | `Lcon` | `l` | `<n>` |
| 3 | `Dcon` | 8 raw bytes | **nothing** — see below |
| 5 | `Lid` | `w` off, `b` seg, `w` label | `<seg>.L<label>[+]<off>` |
| 6 | `Gid` | `w` off, `b` seg, `s` name | `<seg>.<name>[+]<off>` |
| 7 | `Reg` | `w` | `regname[n]` |
| 8 | `Aid` | `w` | `at <n>` — an auto, frame offset |
| 9 | `Pid` | `w` | `at <n>` — a parameter, frame offset |

`Lid` and `Gid` are the same shape and differ only in whether the target is
a numbered local label or a name: a **word signed offset**, then a **byte
segment number** into `segname[11]`, then the target. The offset is
suppressed when zero and gets an explicit `+` when positive. So a global
`int` in the data segment at `foo+4` prints as `data.foo+4`.

`Reg` indexes the same 24-entry `regname[]` as the autos mask, so an
expression can carry not only `d0`..`a7` and `fpac` but the pseudo-registers
`None Anyr Anyl Pair Temp Lo Hi` — allocator states, which is a strong hint
that this node form survives into register allocation.

`Dcon`'s eight bytes are read (`getbytes`, 0x001508) and handed to a routine
at 0x00126A that **does nothing whatsoever** — 22 bytes that link, load the
argument into `a5`, restore and return. So cc3 consumes a double constant
correctly and never prints its value. If you are decoding a stream by
watching cc3's dump, remember that eight bytes vanish silently at every
`Dcon`.

### Field (code 67)

```
    b   width       bit width          <- see correction 6(b): cc3 prints this
    b   base        bit offset            byte as "base" and the next as
    node            the object the field lives in   "width"; they are swapped
```

Printed `base=<b> width=<w>` followed by the single child at depth+2 — **and
the two labels are the wrong way round**, established from cc0's writer
(0x002816, 0x00415A). The bytes themselves are read in the right order.

### The out-of-range branch is a real bug

For `op >= 100` cc3 executes

```c
    sprintf(cp, "Bad == %d", op);
```

where `cp` has never been assigned on that path — verified at 0x000C56,
where the value at `-4(a6)` is pushed without any preceding store. Not a
disassembly artifact: no branch into that arm sets it. It would scribble
through whatever was on the stack.

Nor can cc3 tell you what went wrong on the *other* error paths. `ierror`
(0x001780), used for a bad record tag and for a bad debug type byte,
**discards its caller's message and argument** and calls
`fatal("Internal compiler error: %p", <low 16 bits of its own format-string
address>)`. So a corrupt stream produces

```
cc3: Fatal error: Internal compiler error: 3fe7
```

where `3fe7` is the DATA address of the string `"bad op %d"` inside cc3.
This corrects an earlier reading of 0x001780 as `error("bad op %d", tag)`.

---

# Tags 26 and 27: the debug symbol table

These two are a queue-and-flush pair. A **tag 27** record describes one
symbol; cc3 formats it into a text line, wraps it in a heap node, stamps it
with a running sequence number and **queues** it. A **tag 26** record names
a sequence number and **releases** every queued symbol up to it, printing
the lines at that point in the output. The indirection exists so the front
end can describe a symbol as soon as it is parsed but have the text land at
the right place in the generated code.

In assembly mode each released line is prefixed with `/`, so the symbol
table ends up as assembler comments. In dump mode the tag-26 record prints
` debug location #<n>` instead.

Node layout (fixed by `dbtmake`, 0x000A68, which mallocs
`strlen(text) + 11`):

```
    +0  word    sequence number, 255 until stamped
    +2  long    next in the pending queue
    +6  long    next in the sub-chain (struct members, closing brace)
    +A  char[]  the NUL-terminated text
```

`dbtflush` frees only the head of each queue entry, never the sub-chain —
a small leak, harmless for a one-shot compiler pass.

## A tag 27 record

Read by `dbtread` (0x000684, recursive):

```
    b   class       index into typename[40]  (DATA 0x004004, ONE-based)
    w   line        source line number
   [w   value]              class 0x1F..0x25
   [b   width, b shift, w offset]
                           class >= 0x26  (bit field)
    s   name
    ... a chain of type bytes ...
```

then a chain, each element one byte indexed into the *same* `typename[40]`:

| Type byte | Meaning | Follows | Chain |
|---|---|---|---|
| 0x00 | plain, no word printed | `w` size (not printed) | ends |
| 0x01..0x0B | `char uchar short ushort int uint long ulong float double void` | `w` size, printed `:<n>` | ends |
| 0x0C..0x11 | `struct union enum ptr func array` | `w` size, printed `:<n>` (suppressed for `func`) | **continues** |
| 0x12 | struct/union body | `w` member count, then that many nested tag-27 bodies | ends, with `\t}` |
| 0x13 | named reference | `w`, then `s` | ends |
| 0x14 | — (no name, no payload) | — | **continues** |
| ≥ 0x15 | — | — | `ierror`, fatal |

The chain-continuation test is `ty >= 0x0C` (0x00093C), applied after the
0x12 and 0x13 special cases, which is why 0x14 continues even though it
reads nothing and prints nothing.

So a declaration is a *chain* of derived-type bytes ending in a base type,
read outermost first: `array ptr int` is an array of pointers to int, with
each link carrying its own size word. A `struct` body (0x12) recurses into
`dbtread` once per member, at one greater indent, and the member nodes are
linked onto the opening node's sub-chain, followed by a closing `\t}` node.

Classes 0x15 and above are storage classes rather than types:
`static extern typedef struct union enum "source file" label auto register`
— see `typename[40]` in `cc3tab.h` for the exact assignment. Classes
0x1D and 0x1E (`—`, `label`) set a flag that suppresses the immediate flush,
so a forward struct/union reference stays queued.

Printed shape:

```
line 42: extern 'counter' int:2
line 17: struct 'point' 2 {
	line 18: 'x' int:2
	line 19: 'y' int:2
	}
```

---

# Two output modes

`argv[1]` is the *variant* string; `setvariant` (0x0017BA) turns it into six
flag bytes at BSS 0x00514A. Exactly two bits are ever tested:

* **0x514C bit 1 (`0x02`)** — emit assembly. Clear means dump the record
  stream: every record is prefixed with its own offset in the input
  (`"%ld:\t"`, from an `lseek(fd,0,SEEK_CUR)` wrapper at 0x002060) and
  printed generically.
* **0x514B bit 6 (`0x40`)** — silence `report()`, i.e. all diagnostics.

That dump mode is a debugging aid built into the shipped binary, and it is
what makes the format readable without writing a decoder.

## Triggering cc3's dump mode (exact recipe)

`setvariant` decodes `argv[1]` as a **hex string**, exactly as cc2 does: one
hex digit per character, each *pair* filling one byte, high nibble first,
OR-ed in, starting at **0x0000514A**:

    chars 0-1 -> 0x514A      chars 6-7  -> 0x514D
    chars 2-3 -> 0x514B      chars 8-9  -> 0x514E
    chars 4-5 -> 0x514C      chars 10-11-> 0x514F

Decoding stops at the first NUL, and at any character that is not an
**uppercase** hex digit: the test is `(unsigned)(c-'0') < 10`, else
`(unsigned)(c-'0'-7) < 16`, so `a`..`f` are rejected.

The driver's default variant is `D23402000000`, which puts `0x02` in
chars 4-5 — so 0x514C = 0x02, bit 1 set, assembly mode. Clearing that pair
gives dump mode:

    CC3.PRG D23400000000 <input> [output]

---

# Using the dump to localise a codegen decision

The dump answers "which pass made this decision?" without reading either
pass, and it has already settled one such question (block relocation:
attributed to cc1 by inference, shown to be cc2 by dumping both sides).

The procedure, for any difference between two source spellings:

1. compile both spellings through cpp/cc0/cc1 only;
2. dump each cc1 output with `CC3.PRG D23400000000 <file>`;
3. diff the two dumps.

**Dumps differ** — the decision is already made upstream of cc2, in cc0 or
cc1. **Dumps identical, cc2 outputs differ** — cc2 decides, which is mapped
territory and readable.

## Worked target: the cast/widening asymmetry

An open question of exactly this shape: an explicit cast on a byte member
changes byte-to-long widening from *at the load* (`clr.l d4 / move.b`) to *at
the point of use* (`clr d4 / move.b` … `move.w d4,-(sp) / clr.w -(sp) /
add.l (sp)+,d0`). Removing all casts reproduces the original.

The stack sequence is a runtime word-to-long conversion, i.e. **code
generation for a conversion node** — and cc2 is the code generator. So the
question reduces to whether a conversion node exists in cc1's output.

**The caveat that used to sit here is now discharged.** The expression
emitter has been read, and the dump is more than good enough for this test:

* `Cast` (65) and `Conversion` (66) are distinct operator codes with
  distinct printed names, so a conversion node is directly visible;
* every node carries its own size/signedness code, so a `Conversion S32`
  over an `S8` leaf is unambiguous, and so is its absence;
* the tree is fully parenthesised by indentation, so you can see *where* in
  the expression the node sits.

The one blind spot to keep in mind: a `Dcon` prints nothing at all, so
double constants are invisible in the dump (though their eight bytes are
consumed). Irrelevant to this particular question.

Expected readings:

* **`Conversion` present with the cast, absent without** — cc0 builds it from
  the explicit cast and cc1 does not eliminate it even though the
  surrounding context widens the value anyway. That makes this a *missing
  optimisation* rather than a deliberate choice, and explains the asymmetry:
  the operand with no cast never acquires the node.
* **Trees identical** — cc2 is choosing between a wide load and a runtime
  conversion, and the predicate is in cc2.

---

# What is not reconstructed

Nothing in cc3 proper. All 35 functions between TEXT 0x000110 and 0x00181F
have transcribed bodies in `cc3.c`; three of them (`error`, `warning`,
`strict`, from Mark Williams' shared error module) are never called by cc3
and are marked as such.

Open questions that reading cc3 cannot answer:

* **Which pass writes which record.** cc3 accepts both populations of the
  tag space; it does not tell you who produced them. Settling this needs
  cc1's and cc2's writers, or the dump-both-sides experiment above.
  *Partly closed:* the expression population and 18 of the machine-level tags
  are cc0's — see correction 5 for the exact list. Tags **12** (an
  instruction), **26** (the debug flush) and **29** (undefined reference) are
  emitted by neither cc0 nor cc3, so they belong to cc1 or cc2.
* ~~**The `class` byte of the instruction table** (byte +5 of each 6-byte
  entry, values 0/1/2/8/16). cc3 never reads it. Its meaning lives in cc2.~~
  **CLOSED.** It is not a `class` and byte +4 is not part of the name pointer:
  the entry is `{char *mnemonic; byte operand_count; byte flags}`, and those
  two bytes are byte-identical to cc2's `optab` bytes +0/+1 in **121 of 122**
  entries (the exception is `bsr`, one bit). The values 0/1/2/8/16 are
  0x00/0x01/0x02/0x08/0x10 — cc2's flags byte. See `../opcode-space.md`.
* **Operator codes 68..79.** They pass cc3's range test and index past
  `opname[48]`. Either cc2 never emits them or there are twelve operators
  whose names cc3 lost.
* **Why `mdlname[10]` (codes 10..19) and `mdoname[20]` (codes 80..99) exist
  at all.** Thirty NULL pointers occupying 120 bytes of initialised DATA,
  with fatal handlers wired up for both ranges — reserved for node classes
  that either predate or postdate 1.0.4.

Not worth reconstructing, and identified only:

* TEXT 0x000000–0x00010F — crt0: basepage fixup, argv build, calls `main`.
* TEXT 0x001820–0x003B6D — the bundled library, 8782 bytes. Landmarks are
  listed at the foot of `cc3.c`; the boundary is exact, since `setvariant`
  ends at 0x001820 and 0x001820 is malloc's arena grower.
