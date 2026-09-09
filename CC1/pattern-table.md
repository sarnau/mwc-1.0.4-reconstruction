# cc1's pattern table — located

This was the project's longest-standing open question: `selection-determinism.md`
proved selection is a pure function of the tree but could not find the patterns
themselves. They are here. **[V]**

## The chain, from opcode to emitted instruction

```
  opcode (cc0's operator code)
     |  - 0x14      <-- cc0 encodes operators as cc3's opname[] index + 0x14
     v
  ruleindex[56]              DATA 0xCCE4,  6 bytes: { long rules; word count }
     |
     v
  rule[count]                14 bytes each, out of a 499-rule pool at 0xB19A
     |  rule->+0x0A
     v
  macro byte-code            interpreted at TEXT 0x0022E8
     |
     v
  putbyte(12); putbyte(op)   the tag-12 instruction records cc2/cc3 consume
```

## The tables, all confirmed by exact tiling

| DATA | Size | Contents |
|---|---|---|
| 0xB19A | 499 × 14 = 6986 | **the rule pool** |
| 0xCCE4 | 56 × 6 = 336 | rule index, by `opcode - 0x14` |
| 0xCE34 | 36 × 2 | word masks, selected by `rule[0]` |
| 0xCE7C | 36 × 2 | word masks, selected by `rule[1]` and `rule[7]` |
| 0xCEC4 | 28 × 4 | long masks, selected by `rule[6]` (left) and `rule[8]` (right) |
| 0xA91E | 2043 bytes | **the macro byte-code pool** — 283 distinct programs shared by the 499 rules |
| 0xA2A0 | 45 × 4 | macro-opcode jump table (macro ops 0xC9–0xF5) |
| 0xA354 | 9 × 4 | `match()`'s jump table, by normalised opcode − 0x28 |
| 0xD120 | 168 × 1 | byte table in the macro interpreter |
| 0xD1C8 | 15 × 10 | per-type descriptor; `+0` byte and `+4` word are both read |
| 0xD25E | byte | opcode remap, by `opcode − 0x28` |

**Every boundary above is a tiling result, not an assumption.** The rule pool's
twenty separate lists run end to end with no slack and finish exactly at
0xCCE4; the index table's 336 bytes finish exactly at 0xCE34; 0xCE34 and
0xCE7C are 0x48 bytes apart, i.e. 36 words each.

> **A counting mistake worth recording.** The index table was first sized as
> `(0xCEC4 - 0xCCE4) / 6 = 80` entries, by assuming it ran up to the next
> *known* table. It does not — entries 0x4C onward decode as garbage
> (counts of 16369, pointers outside DATA). The real end is at op **0x4B**,
> giving **56** entries. Dumping the entries and looking at them is what
> caught it. This is the failure mode `BRIEF.md` warns about, made by
> assuming adjacency between two tables that are not adjacent.

## 56 is not a coincidence

cc3's `opname[]` has **56** entries. cc0 encodes operators as `opname` index
+ 0x14. cc1's rule index has **56** entries indexed by `opcode − 0x14`. So all
three passes share one operator ordinal, and this table is the third
independent confirmation of it.

## The rule structure, 14 bytes — `struct pat`

Fully decoded from `matchtree()` (0x003B5E), each field named with the address
of the instruction that reads it. **[V]**

| Off | Field | Read at | Meaning |
|---|---|---|---|
| +0x00 | `p_goal` | 0x3D6C | `goalclass[]` index; must intersect `goalmask[goal]` |
| +0x01 | `p_type` | 0x3D94 | `typeclass[]` index vs the **node's own** type bit |
| +0x02 | `p_reg` | 0x3FAC | result register → `n_reg1` |
| +0x03 | `p_lreg` | 0x3F40 | register the **left** operand must occupy |
| +0x04 | `p_rreg` | 0x3EC2 | register the **right** operand must occupy |
| +0x05 | `p_reg2` | 0x4636 | second result register → `n_reg2` (21 = "same as `p_reg`") |
| +0x06 | `p_lmode` | 0x3E02 | `modeclass[]` index vs the **left** child's `n_mode` |
| +0x07 | `p_ltype` | 0x3DB6 | `typeclass[]` index vs the **left** child's type bit |
| +0x08 | `p_rmode` | 0x3E68 | `modeclass[]` index vs the **right** child's `n_mode` |
| +0x09 | `p_rtype` | 0x3DDA | `typeclass[]` index vs the **right** child's type bit |
| +0x0A | `p_macro` | 0x3EA4 | long → byte-code, all 499 within 0xA91E–0xB113 |

There is no unused byte: the macro pointer is a long filling +0x0A..+0x0D.

> **This table was wrong in four of five entries on the first pass**, before
> `matchtree()` had been read. The correction record — what was claimed, what
> is true, and why the first reading went astray — is kept at the foot of this
> file, because the reasoning is part of the result.

A zero byte in a criterion field means "no constraint": every test is guarded by
`tst.b` first.

**Selection is first-fit, not least-cost.** `matchtree()` walks
`ruleindex[op]`'s list in order and takes the **first** rule whose goal class,
three type classes and two mode classes all hold. There is no cost model
anywhere in cc1, and the only backtracking is a full restart of the scan after
an operand had to be spilled. Exhausting the list gives **"no match, op=%d"**
(0xA77E).

`goalclass` bit **0x8000 means the right operand is the destination** and
**0x4000 the left** — never both, which is the two-address machine showing
through. `modeclass`'s low bits are *directives*, not tests: 0x02 "load into a
register", 0x10 "hard requirement", 0x04/0x08 select the `sellv`/`getoperand`
arm.

On success the winning rule is written into **`node->+0x04`**, and the macro
interpreter reads it back from there.

## The macro byte-code

Interpreted by the function at TEXT **0x0022E8** (2032 bytes).

* Byte **< 0xC8** — a literal instruction opcode. Emitted as
  `putbyte(12); putbyte(op)` after passing through a translation at 0xD120 and
  a helper at 0x73A8. `putbyte` is 0x74F0.
* Byte **0xC8** — end of program.
* Bytes **0xC9–0xF5** — 45 macro operations, dispatched through 0xA2A0.
* There is a **skip mode** (a flag in the frame): while skipping, only 0xDE,
  0xF3, 0xF4 and 0xF5 are examined and everything else is passed over. 0xDE
  clears the flag.

  > **Correction — the [S] reading here was wrong.** This said "0xF3/0xF4/0xF5
  > open conditional regions and 0xDE closes them". They are **jumps**: 0xF3 is
  > an 8-bit absolute offset from the pool base, 0xF4 a 16-bit absolute
  > (**low byte first**), 0xF5 a short backward relative. The *conditionals*
  > are 0xD8 (is this a branch), 0xD9 (is the goal 1 or 2) and 0xE7 (is the
  > value unused); 0xDE closes the region they open.
  >
  > The reason jumps stay live during skip mode is better than the guess it
  > replaces: **the macro pool is heavily tail-merged** — 156 jumps land in the
  > middle of other programs — so a skipped arm must still be able to reach its
  > shared 0xDE. The inference "these three survive skipping, therefore they
  > open regions" confused *what must keep working while skipping* with *what
  > controls skipping*.
* Values ≥ 0xC8 that are not a known macro op raise **"bad macro %d"** (0xA80A).

## Corrections to `selection-determinism.md`

* It lists **five** tables read by `match()`. Two of those are not tables:
  **0xA840** is the string `'call not ofs'` passed to the diagnostic routine
  0x79B6, and **0xC707** is an immediate word stored *into* a node field
  (`move.w #$c707, $10(a5)` at 0x003220), not an address. `match()` reads
  **three** tables: 0xA354, 0xD1C8 and 0xD25E.
* Its central conclusion is **unaffected and now better supported**: the rule
  pool, the index and all five mask tables are static DATA, and the only
  mutable state remains the two words at 0xD77E/0xD780. Selection is still a
  pure function of the tree — and now we can see the function.

---

## Corrections and completions, after transcribing `macro()` in full

The 45 macro operations are now decoded, one by one, from their
jump-table slots; see `cc1-tables.md` §12 and the body in `cc1.c` §22a.
Four claims above need adjusting. **[V]** for each.

1. **`0xF3`/`0xF4`/`0xF5` do not open conditional regions.** They are
   *jumps*: `0xF3 n` sets `pc = 0x00A91E + n`, `0xF4 lo hi` does the
   same with a 16-bit operand (low byte first), and `0xF5 n` is a short
   backward jump, `pc = pc - 1 - n`. What opens a conditional region is
   `0xD8`, `0xD9` or `0xE7`, each of which sets the skip flag when its
   condition fails; `0xDE` still closes it.

   The reason the jumps are examined *while skipping* — which is what
   made them look like region openers — is that the pool is heavily
   tail-merged. 156 of the 1773 instructions in it are jumps into the
   middle of another program, so a skipped arm has to be able to reach
   the shared `0xDE` that ends it. This is a deliberate design, not an
   accident: the byte-code is a tail-merged program, not a per-rule
   template.

2. **Two rule bytes select a mask from `0x00CEC4`, not one.**
   `rule->+0x06` gives the requirement mask for the **left** child
   (`0x002372`–`0x002390`) and `rule->+0x08` for the **right**
   (`0x0023B0`–`0x0023CE`). Both are guarded by `tst.b`, so zero means
   "no requirement". The table has **28** entries (`0x00CEC4`–`0x00CF34`).

3. **The macro pool is 2043 bytes, `0x00A91E`–`0x00B118`**, followed by
   one `0x00` pad and then `typeletter[14]` at `0x00B11A`. The base
   `0x00A91E` is confirmed twice over: it is the minimum of the 283
   distinct `rule->+0x0A` pointers, and it is the constant in the jump
   arithmetic.

4. **`macro()`'s signature is `macro(struct node *p, short goal, short
   lab)`**, not `macro(struct pat *tp)`. It takes the node and reads
   `p->n_patp` itself. Its `goal` argument is the second most useful
   fact in this file: when `emit()` is producing a conditional branch it
   sets `goal = comparison - 0x1B` (at `0x002262`), so goals **13..22**
   are not goals at all but the ten comparison operators. That is what
   `0xD8` tests with `goal >= 13`, and what `0xE8`..`0xEC` index
   `opcodetab[]` with at row `goal + 7`.

One further correction, to `cc1.c`'s `getnode()` comment rather than to
this file: in a `Field` node the byte at **`+0x16` is the field WIDTH**
and the byte at **`+0x17` is the SHIFT**. `macro()` builds the mask as
`((1 << p[0x16]) - 1) << p[0x17]` at `0x00233E`, which only makes sense
that way round.

---

## Correction record: how the rule structure was first read wrong

The table above is now correct. As first written it was **wrong in four of its
five entries**. `matchtree()`
(0x003B5E) has since been read instruction by instruction; the full decode,
with the address of the instruction that reads each field, is in
**`cc1-tables.md` §12**. Summary of the corrections, all `[V]`:

| Offset | This file said | Actually |
|---|---|---|
| +0x00 | mask vs the **node's** attribute mask | `goalclass[]` index, tested against `goalmask[goal]` — the **goal** |
| +0x01 | **left child's** mask | the **node's own** type class |
| +0x02..+0x05 | not decoded | `p_reg`, `p_lreg`, `p_rreg`, `p_reg2` — four register codes |
| +0x06 | not decoded | the **left** child's mode class (`modeclass[]`) |
| +0x07 | **right child's** mask | the **left** child's type class |
| +0x08 | register/constraint mask vs the live set | the **right** child's mode class |
| +0x09 | not decoded | the **right** child's type class |
| +0x0A | macro pointer | correct — and it is a long, so it fills +0x0A..+0x0D. There is no separate +0x0C field. |

Also corrected: `0x00D1C8` is 14 × 10, not 15 × 10 (`0x00D1C8 + 140 =
0x00D254` = `swapcmp`); `0x00D25E` is `negcmp[10]`, used by `match()` at
0x0031F0 to invert a comparison when the branch sense is false; and
`0x000007D6`, described here as "the matcher helper", is `trymatch()` — the
already-reconstructed wrapper of section 9, not a private helper.

The three mask tables were sized by scanning all 499 rules for the maximum
value of each index byte, then confirming by tiling: `goalclass[36]` at
0x00CE34 and `typeclass[36]` at 0x00CE7C are exact; `modeclass[28]` at
0x00CEC4 ends exactly at 0x00CF34.

> **Closed (2026-09-09): the 14 bytes between `modeclass` and `rtname` are the
> macro interpreter's inline constant pools**, not "three unattributable
> longs" — that guess mis-counted 3 words + 2 longs as longs. They are
> `icons[3]` at 0x00CF34 = `{8, 1, 255}` and `lcons[2]` at 0x00CF3A =
> `{0xFFFF, 0x80000000}`, filling 0x00CF34..0x00CF42 exactly (rtname[0] at
> 0x00CF42). Macro op **0xE1 (`ICON n`)** loads `icons[n-1]` into the fake
> operand node (`cc1.c` 0x00CF34 read at the interpreter), and **0xEE
> (`LCON n`)** loads `lcons[n-1]`. These are the small constants the idiom
> series leans on throughout — `icons` supplies the `#1`/`#8`/`#255` of the
> `addq`/shift/`and.w #255` idioms, and `lcons[0]`=0xFFFF is the `and.l #$FFFF`
> that zero-extends an unsigned dividend (`CC1/optimizations.md` §4d). **[V]**
