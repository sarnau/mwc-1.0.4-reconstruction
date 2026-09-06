# The record stream that cc0 *writes*

Companion to [`../CC3/intermediate-format.md`](../CC3/intermediate-format.md),
which describes the same format from the **reader's** side. That file was built
by reading `CC3.PRG`; this one was built by reading every one of the **54 call
sites of `putbyte()`** in `CC0.PRG`, plus the five primitives they go through.
Where the two disagree, or where one says more than the other, it is called out
in **bold**.

Confidence: `[V]` read instruction by instruction · `[S]` control flow verified,
code paraphrased · `[I]` identified, not read.

---

## 0. Framing, and the one thing to get right first

Everything cc0 writes goes through five routines, all in TEXT
`0x0079B0..0x007B34`:

| Address | Name | What it writes | Conf |
|---|---|---|---|
| 0x0079B0 | `putbyte(c)` | one byte, `c & 0xFF`; `fatalerr("temporary file write error")` on failure | [V] |
| 0x0079F0 | `putdouble(p)` | **8** bytes from `p`, in memory order (the count is a literal 8) | [V] |
| 0x007A1A | `putword(v)` | 2 bytes of `v`, in memory order | [V] |
| 0x007A4A | `putlong(v)` | 4 bytes of `v`, in memory order | [V] |
| 0x007ACC | `putname(s)` | the bytes of `s`, then `'_'`, then `0` | [V] |
| 0x007B0C | `putstring(s)` | the bytes of `s`, then `0` | [V] |

**The stream is plain big endian.** `putword` and `putlong` spill the value to a
stack slot and then write its bytes in *memory* order, which on a 68000 is most
significant first. There is **no byte swapper anywhere in cc0**.

> This matters because `../GUIDE.md` §2a states — correctly, and confirmed three
> ways — that *"every multi-byte quantity this toolchain writes to a file uses
> the same transform: a byte swap within each 16-bit half"*. **That claim does
> not extend to the cc0/cc1 record stream.** The rule holds for object files and
> archives; it does not hold here. It is consistent (this stream never leaves
> the machine, object files do) and it agrees with cc3's reader, which
> byte-assembles big endian — but a decoder written from the guide alone would
> get every word wrong. `../GUIDE.md` §2a should be read as "every *object*
> format", not "every format".

**`putname` appends an underscore.** This is MWC's C-to-assembler name mangling
(`main` → `main_`, exactly as `disk2/CRTS0.S` spells it in `jsr main_`), and it
happens **in the front end**. Consequence: *every linker-visible symbol name in
the record stream already carries a trailing `_`.*
**`../CC3/intermediate-format.md` does not mention this** — its `Gid` row says
the payload is "`s` name", and cc3 prints that name verbatim, underscore
included.

`putstring` is the un-mangled form and is used for things that are *text*
rather than linker symbols: the file name (tag 1), the module name (tag 24) and
the debug records' identifiers for non-linker classes (tag 27).

---

## 1. The complete tag inventory

Derived mechanically: every `jsr $79b0` site in `text2.asm` was listed together
with the instruction that set up its argument. Twenty-four distinct tags are
written; six of the tags cc3 knows are never produced.

| Tag | cc3's name | Payload cc0 writes | Written at | Conf |
|---:|---|---|---|---|
| 1 | file name | `s` file name (`putstring`) | 0x005C08 | [V] |
| 2 | *(local label)* | `w` label number | 0x0024AC (`putlab`) | [V] |
| 3 | *(end of stream)* | — | 0x0008C8 (`main`) | [V] |
| 4 | global label | `s` name **+`_`** (`putname`) | 0x000E3A when `s_class == 4` | [V] |
| 5 | static label | `s` name **+`_`** (`putname`) | 0x000E3A otherwise | [V] |
| 6 | block | `w` byte count | 0x000B0E, 0x0056EE, 0x005870, 0x005920, 0x006AA0 | [V] |
| 7 | prolog | — | 0x000D2C | [V] |
| 8 | epilog | — | 0x000E06 | [V] |
| 10 | *(autos)* | `w` **`-framesize`**, `w` register mask | 0x000138, 0x0004C6 | [V] |
| 11 | *(jump)* | `w` label number | 0x0024CC (`putjump`) | [V] |
| 13 | line number | `w` line number | 0x002536, 0x005BEE | [V] |
| 14 | return expression | *node* | `outrecord` from 0x007630 | [V] |
| 15 | effect expression | *node* | `outrecord` from 0x00047C, 0x005A6E, 0x007480, 0x0074BE, 0x00767E | [V] |
| 16 | switch expression | *node* | `outrecord` from 0x007270 | [V] |
| 17 | switch body | `w` default label, `w` count, count × (`w` **value**, `w` **label**) | 0x00730E | [V] |
| 18 | initialization expression | *node* | `outrecord` from 0x005A02 | [V] |
| 19 | initialize absolute block | `b` count, count × `b` | 0x003D48 (`putblock`) | [V] |
| 20 | *(alignment)* | `b` **always 0** | 0x0007B6 (`puteven`) | [V] |
| 21 | jump if true | `w` label, then *node* | `outrecord` from 0x00706E | [V] |
| 22 | jump if false | `w` label, then *node* | `outrecord` from 0x007142, 0x0071C4 | [V] |
| 23 | *(segment)* | `b` segment number | 0x007AB0 (`setseg`) | [V] |
| 24 | module name | `s` module name (`putstring`) | 0x005C44 | [V] |
| 25 | *(`.comm`)* | `s` name **+`_`**, `w` size | 0x000AD4 | [V] |
| 27 | *(debug symbol)* | see §3 | 0x001560, 0x001640, 0x00173A | [V] tags, [S] body |

### Tags cc0 never writes

**0, 9, 12, 26, 28, 29.** Established by exhaustion of the `putbyte` call
sites, not by inference.

* **12** is one 68000 instruction — cc1/cc2 territory, exactly as expected.
* **0, 9** are rejected by cc3 as well.
* **29** (`undefined reference`) is not cc0's.
* **26** (the debug-location flush) is the surprise: **cc0 writes tag 27 but
  never tag 26.** cc3's tags 26/27 are a queue-and-flush pair — a 27 queues a
  symbol line and a 26 releases every line up to a sequence number. cc0
  produces only the queueing half. Either cc1 inserts the flushes when it lays
  out code (it is the pass that knows where the code lands, which is the whole
  point of the indirection), or a cc0-only stream fed straight to cc3 leaks its
  entire debug symbol table unprinted. Deciding that needs cc1's writer, so it
  is recorded here as an **open question, newly sharpened**.
* **28** — see §2.

### `../CC0/cc0-tables.md` §7 was one tag short

That section lists the constant tags as "1, 2, 3, 5, 6, 7, 8, 10, 11, 13, 17,
18, 19, 20, 23, 25 and 27". Two corrections:

* **tag 24 (module name) is missing** — it is written at 0x005C44, once per
  translation unit, from the first `#` line cc0 sees;
* **tag 4 (global label) is missing** because it is not a constant: 0x000E1E is
  `putbyte(s->s_class == 4 ? 4 : 5)`, so tags 4 and 5 come from the same site
  and storage class 4 is the *only* class that produces a `.globl`.

The "six more sites write a tag held in a variable" remark resolves to exactly
one site that writes a *tag* from a variable — `outrecord`'s `putbyte(tag)` at
0x00404C, whose eleven call sites all pass a literal (14, 15, 16, 18, 21 or
22) — plus 0x000E38 above. The other variable `putbyte` sites are all writing
*payload*.

---

## 2. Tag 28 is settled: cc0 does not emit it, and the 0x1C byte is a class code

`../CC3/intermediate-format.md`'s correction log declines to claim that cc0
emits tag 28, noting only that *"the 0x1C byte at cc0 0x001560 is payload of tag
0x1B, not a tag"*. That caution was right, and the reason is now positive
rather than negative. Reading 0x001528 straight through:

```
        putbyte(27);            /* the record tag                         */
        putbyte(0x1C);          /* the CLASS byte                         */
        putword(lineno);
        putstring(srcfile);     /* the name                               */
        putbyte(0);             /* the type chain: one element, code 0    */
        putword(0);             /* that element's size word               */
```

That is a complete, well-formed tag-27 record in the shape
`../CC3/intermediate-format.md` gives for `dbtread`: `b class`, `w line`,
`s name`, then a chain of type bytes. And `0x1C` indexes cc3's
`typename[40]` — where entry 28 (`0x1C`) is **`"source file"`**. So the record
says *"line N of source file `foo.c`"*, and cc3 prints it as such.

The second site, 0x00162C, writes class **`0x1D`** the same way — cc3's
`typename[0x1D]` is the NULL entry that sets `dbtflag`, i.e. the
"don't flush yet" class — with a one-character name and the same `0/0` chain.

Two independent confirmations that the class byte really is a `typename[]`
index, both from tables cc0 indexes and cc3 names:

* the type-chain map at DATA **0x00AB5C** (§21.1 of `cc0-tables.md`), indexed by
  cc0's own type code, maps 1→1 … 6→6, **7→0xFF** (pointer: not a base type,
  and a fatal if it ever reaches here), 8→7, 9→8, 10→9, 11→0x0A, 12→0x0B,
  13/14→0x0C, 15/16→0x0D, 17/18→0x0E — a **perfect match, code for code**, with
  cc3's `typename[1..0x0E]` = `char uchar short ushort int uint long ulong float
  double void struct union enum`;
* the derivation map at DATA **0x00AB70**, indexed by `TLIST.t_kind`, gives
  pointer→`0x0F`, function→`0x10`, array→`0x11`, flexible-array→`0xFF` — again a
  perfect match with cc3's `ptr func array`, and it confirms that `unflex()` is
  expected to have removed kind 3 before this point.

So **there is no tag 28 in cc0's output at all**, cc3's leftover name for it is
explained as neither more nor less than a leftover, and — a small bonus — the
above is the strongest available check that cc3's one-based reading of
`typename[40]` is correct, since cc0's two little translation tables were built
against the same numbering.

---

## 3. Tag 27, the debug symbol record — from the writer

Written by 0x00196A [S], gated by `variant[2] & 0x14` (0x10 for the full form,
0x04 for a lighter one). Payload, in order:

```
    b   class       classmap[s_class]           DATA 0x00AB74, 0xFF = fatal
    w   line        s_line, or the emitter's last line
   [b   width, b shift]            when class >= 0x26   (SYM +0x12, +0x13)
   [w   value]                     when class >= 0x1F   (SYM +0x18 = s_value)
    s   name        putname() with '_' when class <  0x18,
                    putstring() with no '_' when class >= 0x18
    ... type chain, one byte per link, outermost first ...
```

This agrees with cc3's `dbtread` and adds four things cc3 could not say:

1. **The order inside the optional fields is (width, shift) *then* value**, and
   both are present for a bit field. cc3's table lists
   `[w value]` for 0x1F..0x25 and `[b width, b shift, w offset]` for ≥ 0x26 as
   alternatives; cc0 writes the bit-field pair **and then** the word, so ≥ 0x26
   carries all three (`b`, `b`, `w`), and the "offset" cc3 reads is `s_value`.
2. **`SYM +0x12` and `+0x13` are the bit field's width and shift.** `cc0.c`
   marked them `s_pad12[2]`, "[I] not identified". They are the two bytes
   written here, and cc3 names them.
3. **Only classes below 0x18 get the underscore** — i.e. only the three
   linker-visible classes (cc3's `static`, the unnamed 0x16, and `extern`). A
   typedef, a tag, a member, a label, an auto or a parameter is written with its
   plain C name.
4. Where `s_type` is zero (a bare tag symbol) the emitter *synthesises* a type
   from the class through the 11-arm jump table at DATA 0x00A282 — struct → 13,
   union → 15, enum → 17 — before walking the chain (0x001A18..0x001A5C). An
   out-of-range class is `icerror2(316)`.

The function body lives in another pass's range and is not transcribed here;
only the format is.

---

## 4. The expression-node format, writer side

`outrecord()` (0x004028) is `fixtree(e, tag, -1)`, `putbyte(tag)`,
`if (tag == 21 || tag == 22) putword(label)`, `outexpr(e)`.

> Small correction: `cc0.c` described this as `fixtree(e, -1, tag)`. The pushes
> at 0x004038 are `-1`, then the tag, then the node, so the tag is the **second**
> parameter.

`outexpr()` (0x004080) writes, for each node:

```
    w   op                      the operator or leaf code; 0 for a missing child
    b   type                    the WIRE size code (wiretype[], set by fixtree)
   [w   nbytes]                 only when type == 9 (Blk): TAG.t_size at e_x+4
    ... op-specific payload ...
```

and then dispatches on `op` through the 10-entry search table at DATA 0x00A422
(9 real keys `1 2 3 5 6 7 8 9 0x43`, last key a duplicate of the first and
therefore dead; default arm 0x004180):

| op | cc3's name | payload cc0 writes | Conf |
|---:|---|---|---|
| 0 | `Nil` | **`w 0` and nothing else** — no type byte, no payload | [V] |
| 1 | `Icon` | `w` value (the word at NODE +0x0C) | [V] |
| 2 | `Lcon` | `l` value | [V] |
| 3 | `Dcon` | 8 raw bytes (`putdouble`) | [V] |
| 5 | `Lid` | `w` offset (+0x0C), `b` segment (+0x0E), `w` label (+0x10) | [V] |
| 6 | `Gid` | `w` offset (+0x0C), `b` segment (+0x0E), `s` name **+`_`** | [V] |
| 7 | `Reg` | `w` register number | [V] |
| 8 | `Aid` | `w` frame offset | [V] |
| 9 | `Pid` | `w` frame offset | [V] |
| 0x43 | `Field` | `b` width (NODE +0x10), `b` bit offset (+0x11), then **one** child | [V] |
| *any other* | an operator | **both children, left then right** | [V] |

Full agreement with the reader, and four refinements:

* **`Nil` really is just a zero word.** cc0 reaches it by `outexpr(0)`, i.e. a
  NULL child pointer, and writes `putword(0)` and returns before the type byte.
  So cc3's "no size byte and no payload" is right, and the *reason* is that the
  writer never had a node at all.
* **Every operator node always writes exactly two slots**, filling the second
  with `Nil` for a unary operator. That is not a convention the reader inferred
  — it is the default arm of the writer's switch.
* **`Field`'s two bytes are (width, bit offset), and
  `../CC3/intermediate-format.md` has them the wrong way round.** The Field
  node is built at 0x002816 by
  `move.b $12(a3), $10(a0)` / `move.b $13(a3), $11(a0)` — straight from the
  member symbol's `s_fwidth` (+0x12, the field's width in bits) and `s_foff`
  (+0x13, its bit offset), both of which were named independently by reading
  `declcheck` (0x0021CC, 0x0021DE). `outexpr` then writes NODE +0x10 first.
  So the payload is **`b width, b bit-offset`**, and cc3's table

  ```
      b   base        bit offset
      b   width       bit width
  ```

  is **transposed**. Note that cc3 is *right* about the same pair in its
  tag-27 handler (`[b width, b shift, w offset]`, which matches cc0's
  0x0019CA exactly) — so the error is confined to the expression-stream
  section and cc3 itself is internally inconsistent. In cc3 the consequence is
  only a mislabelled dump line; in a decoder written from that table it would
  swap every bit field.
* **`Blk`'s extra word is `TAG.t_size`**, read from `e_x + 4` — the same field
  `tsize()` uses, so the byte count in the record is the aggregate's real size.

`outexpr`'s body is in another pass's range and is not transcribed here.

---

## 5. What the record stream tells you about *source distinctions*

This is the part that bears on the question the brief poses — which distinctions
in the C source survive into the tree and which are erased. Everything below was
read in `0x00593C..0x007DA7`.

### Erased before cc1 ever sees it

* **All structured control flow.** There is no `if`, `while`, `for`, `do` or
  `switch` node. `statement()` (0x006E4C) turns every construct into tag-2
  labels, tag-11 jumps and tag-21/22 conditional jumps over an expression.
  Which of the three loop keywords was written is **not recoverable** from the
  stream except by the *shape* of the labels — see the next bullet.
* **`break` and `continue` targets.** They are two label numbers in globals
  (0x00BF5E, 0x00BF60). A `break` is indistinguishable from a `goto` to the same
  label.
* **A local variable's initialiser.** `int i = e;` inside a block is emitted as
  the *expression* `i = e` in a tag-15 record (`initstore`, 0x005998 →
  `autoinit`, 0x005A14). Nothing marks it as an initialiser. Only a **static**
  initialiser keeps its identity, as an `Init` node (op 0x47) in a tag-18
  record.
* **A `return`'s conversion, when it is a no-op.** 0x007610 calls `settype()`
  to rewrite the expression's type *in place* when `cvtok()` says the
  representations already match, so a same-width signedness change at a return
  leaves no node at all.
* **Pointer scaling** (already known from `fixtree`), and with it the fact that
  the multiply came from `+` on a pointer rather than from source arithmetic.
* **The radix of an integer literal** — but *not* its effect: only the resulting
  node kind (`Icon` vs `Lcon`) survives, and the radix chose that kind through
  two different width tests (unsigned 16-bit for octal/hex, signed 16-bit for
  decimal), so `0x8000` arrives as an `Icon` of −32768 and `32768` as an
  `Lcon`. The `l`/`L` suffix likewise leaves no trace beyond the node kind; its
  only other effect is to suppress the "promoted to long" warning.

### Survives, and is decided here

* **Loop shape.** Three different label layouts, chosen in cc0, not downstream:

  ```
  while:   Lc: jf Lb,cond ;  body ;  jump Lc ;  Lb:
  do:      Lt: body ;  Lc: jt Lt,cond ;  Lb:
  for:     [init] ;  jump Lt ;  Lc: [incr] ;  Lt: jf Lb,cond ;
           body ;  jump Lc ;  Lb:
  ```

  **`for` rotates its loop and `while` does not.** The rotation (increment
  emitted before the test, jumped over on entry) is at 0x00748E. So the
  *only* place a `for` and an equivalent `while` differ in the eventual object
  is a decision the front end already made — which is a usable lever for
  output matching, and it is one no later pass can undo.
* **A `switch`'s case order.** `addcase()` (0x00786C) appends in source order
  and never sorts; the tag-17 record is written in that order. The choice
  between a jump table and a linear search is therefore made downstream *from
  source order*, and reordering the cases in the source is a real lever.
* **The default label.** A `switch` with no `default:` uses its *break* label as
  the tag-17 default (0x0072FC), so the record always names a real label and a
  reader cannot tell "no default" from "default: break".
* **The data/bss/pure split for a block-scope `static`**, chosen in
  `localdecls()` (0x006964): `readonly` → segment 2, an initialiser → segment 4,
  neither → segment 5, then back to segment 0. Emitted as a pair of tag-23
  records bracketing the storage.
* **`sizeof` of an `extern` with no known size** is *guessed*, warned about
  ("sizeof(%s) set to %d") and baked in as a constant (`symsize`, 0x006B52).
* **Every symbol's assembler name**, complete with the trailing `_`.

### One source-visible oddity worth testing, and one retracted

1. **`switch (p)` on a pointer.** 0x007236 builds `mkconv(e, int, 0, 0,
   mkicon(eltsize(e)))` — a Conversion node *with a pointer scale* — which
   `fixtree()` then lowers to a **divide**. So switching on a pointer divides it
   by the pointee size before the comparison. The `t > 6` guard does not catch
   it because 7 *is* the pointer code. `[V]` on the instructions, a prediction
   on the behaviour, one `CC3.PRG D23400000000` dump from confirmation.

2. ~~A decimal integer literal ≥ 65536 with bit 15 clear is taken as an `int`.~~
   **Retracted, and the retraction is more useful than the claim was.** The
   decimal path in `number()` does jump over the `andi.l #$ffff0000` test
   (`beq.b $6378` at 0x00636A), which is what suggested the bug. But its own
   test is

   ```
        andi.w  #$8000, d0        / masks the LOW WORD only
        move.l  d0, -$38(a6)
        beq     isint
   ```

   and `move.l` **sets the condition codes from the full long**, so the `beq`
   is testing `(val & 0xFFFF8000) == 0`, not `(val & 0x8000) == 0`. The range
   test is complete. Reading the branch as belonging to the `andi.w` — the
   instruction that *looks* like it sets the flag — is precisely the
   "re-read your operands" slip `../BRIEF.md`'s calibration section names as
   the single semantic error in the ground-truth trial, and here it produced a
   plausible, specific and entirely fictional bug.

   What is actually there is worth having: the two radices use **different
   width tests**. Octal and hex use an *unsigned* 16-bit range
   (`val & 0xFFFF0000`), so `0xFFFF` is an `int` holding −1; decimal uses a
   *signed* one (`val & 0xFFFF8000` must be 0 or 0xFFFF8000), so `32767` is an
   `int` and `32768` is a `long`. Hence `0x8000` and `32768` have **different
   types** in this compiler.

---

## 6. Open questions this pass could not close

* **Who writes tag 26.** cc0 writes 27 and never 26 (§1). Needs cc1's writer.
* **`variant[2]`'s three bits** (0x04, 0x08, 0x10) all gate parts of the tag-27
  emitter, which lives outside this range. The gating sites are 0x001534,
  0x001542, 0x001A6C.
* **What reads `0x00BDCE`**, the counter `statement()` bumps around a `case`
  constant expression (0x006F72). Its only other user is in the expression
  parser's range.
