# cc2's static tables

Every table below was located by reading the code that indexes it, never
by scanning DATA for plausible runs — the mistake recorded at the top of
`jumptables.txt`. For each one: the dispatch or index site, how the entry
count was established, the entry size, and the index expression.

Confidence is marked per claim: **[V]** read instruction by instruction,
**[S]** derived from code that was read but paraphrased, **[I]** inferred
and *not* read. Interpretation of a field's *meaning* is separated from
the fact of its contents, because the contents are certain and some of
the meanings are not.

Segment layout: TEXT 0x000000–0x006ECC, DATA 0x006ECC–0x007B3A,
BSS 0x007B3A–0x008298. File offset = 28 + address.


## The tables tile DATA contiguously

This is the strongest evidence for the entry counts, and it is worth
stating first. Between the last string before them and the first string
after them, these four regions abut exactly:

| Region | Bytes | Content |
|---|---|---|
| 0x006ECC–0x0070C4 | 504 | the first five jump tables (22+29+29+24+22 longs) |
| ... | | |
| 0x007262–0x00753D | 732 | **optab**, 122 × 6 |
| 0x00753E–0x00757D | 64 | **eatab**, 64 × 1 |
| 0x00757E–0x007591 | 20 | **revcc**, 10 × 2 |
| 0x007592 | | the string `"bad rev"` |

`0x007262` starts immediately after the NUL of the string `"jump"`
(0x00725D), and `0x00753E` is where `eatab` must start because
`revcc`'s ten entries are bounded by the `cmpi` at 0x0007CC/0x0007D2 and
end one byte before `"bad rev"`. 732/6 = 122 exactly, with no slack.
**[V]**


## 1. optab — the instruction table, DATA 0x007262

* **Entry size** 6 bytes. **Entries** 122 (opcodes 0x00–0x79).
* **Index sites**
  * 0x0004CA `muls.w #$6` — `readinsn()`, index = the opcode byte just
    read from the record stream.
  * 0x002184 `muls.w #$6` — the encoder, index = `node->+0x0A`.
  * 0x002018 `muls.w #$6` — the encoder, index = `node->+0x1C`
    (a branch's condition code).
  * 0x000B80 `muls.w #$6` — the dead-code pass, index = `node->+0x0A`.
* **Count** from the region tiling above, not from a bound check: no
  `cmpi` guards any of the four index sites. cc2 trusts its input here.
  **[V]** that there is no bound check; **[V]** the count.

Entry layout **[V]**:

| Offset | Size | Meaning |
|---|---|---|
| +0 (high byte) | 1 | **operand count**, 1 or 2. Read at 0x000596 to size the node and drive the operand-reading loop. |
| +0 (low byte) | 1 | flags. Only **bit 0x01** is ever read (0x00052A): *the operand is a local label*, i.e. this is a branch. |
| +2 | 2 | the base 68000 instruction word |
| +4 | 2 | **class**, 1..24, the index into the 24-entry encoder dispatch at 0x00700C |

Bits 0x02, 0x08 and 0x10 of the low flag byte are **never read by cc2**
**[V]** — the flags byte has exactly one read site, 0x00052A, testing only
bit 0x01. This was verified decisively for 0x10: the three `andi.w #$10`
sites elsewhere in cc2 read **vflags2** (0x001776, base 0x7D45, the variant
byte) and **eatab** (0x00248C and 0x002616, base 0x753E, the addressing-mode
table) — *not* `optab` (base 0x7262). No instruction anywhere tests bit 0x10
of an optab entry.

**What 0x10 marks (distribution, since it is never read):** it is a
**long-size tag on two-operand instructions.** It is set on **23 of the 24
two-operand `.l` entries** — `add.l addi.l adda.l addq.l sub.l subi.l suba.l
subq.l cmp.l cmpi.l cmpa.l move.l and.l andi.l or.l ori.l eor.l eori.l lsl.l
asr.l lsr.l roxl.l roxr.l` — and clear on every word/byte form and on the
long *one*-operand forms (`clr.l tst.l neg.l ext.l`). **The sole exception is
`movea.l` (op 0x29), which is two-operand `.l` yet lacks the bit** although
its sibling `adda.l` (op 0x08) carries it. That one hand-set irregularity is
the tell: 0x10 was maintained by hand, not derived mechanically from the
size, and one entry was missed. Like the two dead `stats()` counters and the
dead extended opcodes, it is **leftover table structure cc2 inherited and
does not consume** — cc2 takes operation size from `t_word` (which already
encodes it) and from the operand, never from this bit. `0x08` is the matching
`.b` tag (24/24) and `0x02` marks the five data directives (5/5); both are
equally unread. (§ LOW-2 gives the full per-mnemonic distribution over all
29 `.l` mnemonics — 23 carry 0x10, and the six without are `movea.l` plus the
five one-operand forms `neg.l not.l clr.l tst.l ext.l`. Restricting to the
*two-operand* subset, as here, leaves `movea.l` as the single exception,
which is the sharper statement of the same data.)

> **Hypothesis withdrawn.** This said they were "most likely consumed by
> another tool built from the same table". AS.PRG was then read, and the
> obvious candidate does not hold: AS's instruction data has **no counterpart
> to these bits at all**. The bits remain unread and unexplained; do not
> repeat the guess.

Class 0x17 is special-cased before everything else in `readinsn()`
(0x0004D2): it builds a type-9 "lptr" node rather than an instruction.

| op | ops | flag | word | class | mnemonic **[S]** |
|---|---|---|---|---|---|
| 0x00 | 2 | 0x00 | 0xD040 | 1 | add.w |
| 0x01 | 2 | 0x08 | 0xD000 | 1 | add.b |
| 0x02 | 2 | 0x10 | 0xD080 | 1 | add.l |
| 0x03 | 2 | 0x00 | 0x0640 | 2 | addi.w |
| 0x04 | 2 | 0x08 | 0x0600 | 2 | addi.b |
| 0x05 | 2 | 0x10 | 0x0680 | 2 | addi.l |
| 0x06 | 2 | 0x00 | 0xD0C0 | 3 | adda.w |
| 0x07 | 0 | 0x00 | 0x0000 | 0 | (hole) |
| 0x08 | 2 | 0x10 | 0xD1C0 | 3 | adda.l |
| 0x09 | 2 | 0x00 | 0x5040 | 4 | addq.w |
| 0x0A | 2 | 0x08 | 0x5000 | 4 | addq.b |
| 0x0B | 2 | 0x10 | 0x5080 | 4 | addq.l |
| 0x0C | 2 | 0x00 | 0x9040 | 1 | sub.w |
| 0x0D | 2 | 0x08 | 0x9000 | 1 | sub.b |
| 0x0E | 2 | 0x10 | 0x9080 | 1 | sub.l |
| 0x0F | 2 | 0x00 | 0x0440 | 2 | subi.w |
| 0x10 | 2 | 0x08 | 0x0400 | 2 | subi.b |
| 0x11 | 2 | 0x10 | 0x0480 | 2 | subi.l |
| 0x12 | 2 | 0x00 | 0x90C0 | 3 | suba.w |
| 0x13 | 0 | 0x00 | 0x0000 | 0 | (hole) |
| 0x14 | 2 | 0x10 | 0x91C0 | 3 | suba.l |
| 0x15 | 2 | 0x00 | 0x5140 | 4 | subq.w |
| 0x16 | 2 | 0x08 | 0x5100 | 4 | subq.b |
| 0x17 | 2 | 0x10 | 0x5180 | 4 | subq.l |
| 0x18 | 2 | 0x00 | 0xB040 | 11 | cmp.w |
| 0x19 | 2 | 0x08 | 0xB000 | 11 | cmp.b |
| 0x1A | 2 | 0x10 | 0xB080 | 11 | cmp.l |
| 0x1B | 2 | 0x00 | 0x0C40 | 2 | cmpi.w |
| 0x1C | 2 | 0x08 | 0x0C00 | 2 | cmpi.b |
| 0x1D | 2 | 0x10 | 0x0C80 | 2 | cmpi.l |
| 0x1E | 2 | 0x00 | 0xB0C0 | 3 | cmpa.w |
| 0x1F | 0 | 0x00 | 0x0000 | 0 | (hole) |
| 0x20 | 2 | 0x10 | 0xB1C0 | 3 | cmpa.l |
| 0x21 | 2 | 0x00 | 0x3000 | 16 | move.w |
| 0x22 | 2 | 0x08 | 0x1000 | 16 | move.b |
| 0x23 | 2 | 0x10 | 0x2000 | 16 | move.l |
| 0x24 | 0 | 0x00 | 0x0000 | 0 | (hole) |
| 0x25 | 0 | 0x00 | 0x0000 | 0 | (hole) |
| 0x26 | 0 | 0x00 | 0x0000 | 0 | (hole) |
| 0x27 | 2 | 0x00 | 0x3040 | 3 | movea.w |
| 0x28 | 0 | 0x00 | 0x0000 | 0 | (hole) |
| 0x29 | 2 | 0x00 | 0x2040 | 3 | movea.l |
| 0x2A | 2 | 0x00 | 0xC040 | 5 | and.w |
| 0x2B | 2 | 0x08 | 0xC000 | 5 | and.b |
| 0x2C | 2 | 0x10 | 0xC080 | 5 | and.l |
| 0x2D | 2 | 0x00 | 0x0240 | 6 | andi.w |
| 0x2E | 2 | 0x08 | 0x0200 | 6 | andi.b |
| 0x2F | 2 | 0x10 | 0x0280 | 6 | andi.l |
| 0x30 | 2 | 0x00 | 0x8040 | 5 | or.w |
| 0x31 | 2 | 0x08 | 0x8000 | 5 | or.b |
| 0x32 | 2 | 0x10 | 0x8080 | 5 | or.l |
| 0x33 | 2 | 0x00 | 0x0040 | 6 | ori.w |
| 0x34 | 2 | 0x08 | 0x0000 | 6 | ori.b |
| 0x35 | 2 | 0x10 | 0x0080 | 6 | ori.l |
| 0x36 | 2 | 0x00 | 0xB140 | 12 | eor.w |
| 0x37 | 2 | 0x08 | 0xB100 | 12 | eor.b |
| 0x38 | 2 | 0x10 | 0xB180 | 12 | eor.l |
| 0x39 | 2 | 0x00 | 0x0A40 | 6 | eori.w |
| 0x3A | 2 | 0x08 | 0x0A00 | 6 | eori.b |
| 0x3B | 2 | 0x10 | 0x0A80 | 6 | eori.l |
| 0x3C | 2 | 0x00 | 0xE148 | 7 | lsl.w |
| 0x3D | 2 | 0x08 | 0xE108 | 7 | lsl.b |
| 0x3E | 2 | 0x10 | 0xE188 | 7 | lsl.l |
| 0x3F | 2 | 0x00 | 0xE040 | 7 | asr.w |
| 0x40 | 2 | 0x08 | 0xE000 | 7 | asr.b |
| 0x41 | 2 | 0x10 | 0xE080 | 7 | asr.l |
| 0x42 | 2 | 0x00 | 0xE048 | 7 | lsr.w |
| 0x43 | 2 | 0x08 | 0xE008 | 7 | lsr.b |
| 0x44 | 2 | 0x10 | 0xE088 | 7 | lsr.l |
| 0x45 | 2 | 0x00 | 0xE150 | 7 | roxl.w |
| 0x46 | 2 | 0x08 | 0xE110 | 7 | roxl.b |
| 0x47 | 2 | 0x10 | 0xE190 | 7 | roxl.l |
| 0x48 | 2 | 0x00 | 0xE050 | 7 | roxr.w |
| 0x49 | 2 | 0x08 | 0xE010 | 7 | roxr.b |
| 0x4A | 2 | 0x10 | 0xE090 | 7 | roxr.l |
| 0x4B | 1 | 0x00 | 0x4440 | 10 | neg.w |
| 0x4C | 1 | 0x08 | 0x4400 | 10 | neg.b |
| 0x4D | 1 | 0x00 | 0x4480 | 10 | neg.l |
| 0x4E | 1 | 0x00 | 0x4640 | 10 | not.w |
| 0x4F | 1 | 0x08 | 0x4600 | 10 | not.b |
| 0x50 | 1 | 0x00 | 0x4680 | 10 | not.l |
| 0x51 | 1 | 0x00 | 0x4240 | 10 | clr.w |
| 0x52 | 1 | 0x08 | 0x4200 | 10 | clr.b |
| 0x53 | 1 | 0x00 | 0x4280 | 10 | clr.l |
| 0x54 | 1 | 0x00 | 0x4A40 | 10 | tst.w |
| 0x55 | 1 | 0x08 | 0x4A00 | 10 | tst.b |
| 0x56 | 1 | 0x00 | 0x4A80 | 10 | tst.l |
| 0x57 | 1 | 0x01 | 0x6700 | 8 | beq |
| 0x58 | 1 | 0x01 | 0x6C00 | 8 | bge |
| 0x59 | 1 | 0x01 | 0x6E00 | 8 | bgt |
| 0x5A | 1 | 0x01 | 0x6200 | 8 | bhi |
| 0x5B | 1 | 0x01 | 0x6400 | 8 | bcc |
| 0x5C | 1 | 0x01 | 0x6F00 | 8 | ble |
| 0x5D | 1 | 0x01 | 0x6500 | 8 | bcs |
| 0x5E | 1 | 0x01 | 0x6300 | 8 | bls |
| 0x5F | 1 | 0x01 | 0x6D00 | 8 | blt |
| 0x60 | 1 | 0x01 | 0x6600 | 8 | bne |
| 0x61 | 1 | 0x01 | 0x6000 | 8 | bra |
| 0x62 | 1 | 0x00 | 0x4EC0 | 14 | jmp |
| 0x63 | 1 | 0x00 | 0x6100 | 8 | bsr |
| 0x64 | 1 | 0x00 | 0x4E80 | 14 | jsr |
| 0x65 | 2 | 0x00 | 0x81C0 | 18 | divs |
| 0x66 | 2 | 0x00 | 0x80C0 | 18 | divu |
| 0x67 | 2 | 0x00 | 0xC1C0 | 18 | muls |
| 0x68 | 2 | 0x00 | 0xC0C0 | 18 | mulu |
| 0x69 | 2 | 0x00 | 0x41C0 | 15 | lea |
| 0x6A | 2 | 0x00 | 0x7000 | 17 | moveq |
| 0x6B | 2 | 0x00 | 0x0140 | 9 | bchg |
| 0x6C | 2 | 0x00 | 0x0180 | 9 | bclr |
| 0x6D | 2 | 0x00 | 0x01C0 | 9 | bset |
| 0x6E | 2 | 0x00 | 0x0100 | 9 | btst |
| 0x6F | 1 | 0x00 | 0x4880 | 13 | ext.w |
| 0x70 | 1 | 0x00 | 0x48C0 | 13 | ext.l |
| 0x71 | 1 | 0x00 | 0x4840 | 14 | **pea** **[V]** |
| 0x72 | 1 | 0x00 | 0x4840 | 13 | **swap** **[V]** |

> **These two were the wrong way round**, and were briefly marked [V] while
> still swapped. CC3.PRG's `itab` names the same opcode indices directly:
> 113 = `pea`, 114 = `swap`. Both share base word 0x4840 and are separated by
> the class field, which this table had right all along. The [V] came from
> using AS.PRG to confirm the *pair* — which it does — and reading that as
> confirmation of the *assignment*, which it does not. See `../opcode-space.md`.

| 0x73 | 1 | 0x02 | 0x0000 | 20 | pseudo0 |
| 0x74 | 1 | 0x02 | 0x0000 | 21 | pseudo1 |
| 0x75 | 1 | 0x02 | 0x0000 | 22 | pseudo2 |
| 0x76 | 1 | 0x02 | 0x0000 | 23 | pseudo3 |
| 0x77 | 1 | 0x02 | 0x0000 | 24 | pseudo4 |
| 0x78 | 1 | 0x01 | 0x57C9 | 19 | dbeq |
| 0x79 | 1 | 0x01 | 0x51C8 | 19 | dbra |

### How the mnemonics were assigned, and how far to trust them

The `word` column is **[V]** — it is the literal table content. The
mnemonic column is **[S]**: each word was decoded as a 68000 encoding
and the result checked against three independent constraints, all of
which hold.

1. **The triples.** Almost every mnemonic occupies three consecutive
   slots whose words differ only in the size field, in the fixed order
   **.w, .b, .l** — e.g. `D040 / D000 / D080` is `add.w / add.b /
   add.l`. Where a byte form does not exist (`adda`, `suba`, `cmpa`)
   the middle slot is a hole of six zero bytes. That the holes fall
   exactly at 0x07, 0x13, 0x1F — the byte slot of the three address-
   register instructions — is a strong check on the whole scheme.
2. **The branch block.** Slots 0x57–0x61 hold `6700 6C00 6E00 6200
   6400 6F00 6500 6300 6D00 6600 6000`, i.e. BEQ BGE BGT BHI BCC BLE
   BCS BLS BLT BNE BRA. That 0x61 is BRA independently confirms
   `tail-merging.md`'s "0x61 is the unconditional jump", which was read
   out of the optimiser without ever seeing this table.
3. **The reverse-condition table** (§3 below) permutes 0x57–0x60 as
   EQ↔NE, GE↔LT, GT↔LE, HI↔LS, CC↔CS. Every pair is consistent with
   the mnemonics assigned from the encodings. Two derivations from
   unrelated data agreeing is why this column is [S] and not [I].

Two residues, stated rather than papered over:

* The shift block (0x3C–0x4A) decodes as **LSL, ASR, LSR, ROXL, ROXR**.
  This entry used to add that "LSL and ROXL have the i/r bit (0x20) set —
  register count — while ASR, LSR and ROXR do not", and guessed the
  assembler patched it.
  > **That was a misreading.** The bit that differs is **0x100**, the 68000
  > shift *direction* bit (1 = left) — exactly what distinguishes LSL from
  > LSR and ROXL from ROXR. Nothing patches anything; the templates were
  > right and the reading of them was wrong. Confirmed against AS.PRG's
  > independent instruction data. The five mnemonics are now **[V]**.
* 0x71 and 0x72 hold the **same word 0x4840**, which is SWAP for
  mode 000 and PEA for every other mode. Their classes differ (0x0E vs
  0x0D), so the encoder distinguishes them; the naming is [I].
* 0x73–0x77 have **no instruction word at all** (0x0000) and classes
  0x14–0x18. They are pseudo-ops, and their five class handlers are the
  last five entries of the class table. What each does is not known.
  Two of them are load-bearing elsewhere:
  * `delabel()` protects a label whose next node is an instruction with
    an opcode in **0x73..0x77** (0x000A12/0x000A1A) — so these are the
    directives whose preceding label must never be deleted.
  * `deadcode()` treats an instruction of **class 0x15** as not falling
    through (0x000B88) — and only opcode **0x74** has class 0x15.


## 2. eatab — the addressing-mode table, DATA 0x00753E

* **Entry size** 1 byte. **Entries** 64.
* **Index** the low six bits of an operand's mode word, masked at
  0x0021CC / 0x0021AE with `andi.w #$3f` — i.e. the raw 68000 effective
  -address field, `mode<<3 | reg`. **[V]**
* **Count** 64 from the mask, and confirmed by the region tiling. **[V]**
* Read at 15 sites in the encoder (0x00223E … 0x00288C), always as
  `if (eatab[ea] & bit)`.

Contents **[V]**:

| ea range | 68000 mode | value |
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

Bit meanings, derived by inverting the table against the 68000's own
addressing-mode categories — every bit lands on a named category
exactly, with no exceptions, which is why this is [S] rather than [I]:

| Bit | Set for | Category |
|---|---|---|
| 0x01 | `Dn` only | data register direct |
| 0x02 | `An` only | address register direct |
| 0x04 | `(An)+` only | postincrement |
| 0x08 | `-(An)` only | predecrement |
| 0x10 | everything except `An` and the invalid slots | **data** |
| 0x20 | everything except PC-relative and immediate | **alterable** |
| 0x40 | `(An)`, `d(An)`, `d(An,Xn)`, `abs`, PC-relative | **control** |
| 0x80 | data ∩ alterable | **data alterable** |


## 3. revcc — reverse branch conditions, DATA 0x00757E

* **Entry size** 2 bytes. **Entries** 10.
* **Index** `cc - 0x57`, in `revcc()` at 0x0007C0. The bound is explicit:
  `cmpi.w #$57 / blt` and `cmpi.w #$60 / ble`, otherwise fatal
  `"bad rev"`. **[V]**

| in | out |
|---|---|
| 0x57 BEQ | 0x60 BNE |
| 0x58 BGE | 0x5F BLT |
| 0x59 BGT | 0x5C BLE |
| 0x5A BHI | 0x5E BLS |
| 0x5B BCC | 0x5D BCS |
| 0x5C BLE | 0x59 BGT |
| 0x5D BCS | 0x5B BCC |
| 0x5E BLS | 0x5A BHI |
| 0x5F BLT | 0x58 BGE |
| 0x60 BNE | 0x57 BEQ |

Note what is **not** here: 0x61 (BRA) has no reverse, which is why the
conditional-jump-over-a-jump fold at 0x000CE8 can only ever run on a
conditional — it calls `revcc()` on `a5->+0x1C` unguarded.


## 4. segcode — segment to object code, DATA 0x007806

* **Entry size** 1 byte. **Entries** 6.
* **Index** a segment number 0..5. Three read sites, all in `assemble()`:
  0x003A12 (index = the area loop counter), 0x003AF2 and 0x003D76
  (index = `sym->+0x08`). **[V]**
* **Count** 6, from the area loop's bound (`a4` runs 0x7E84..0x7EC0 in
  steps of 12). **[V]**
* Static contents `00 00 03 00 04 05`, but **entry 3 is overwritten at
  run time** by 0x003926: `segcode[3] = (vflags1 & 0x01) ? 3 : 4`. So
  the effective table is `0, 0, 3, 3|4, 4, 5`.

Used for two things at once, which is unusual enough to be worth
flagging: it is both the index into the object header's size array
(0x003A22) and the low nibble of a symbol's type byte and of a
relocation's type word (0x003AFC, 0x003D80).

Segment 5 is **bss** — [V] from two places: `assemble()` refuses to
give area 5 a file offset (0x00396E), and record opcode 25 (`.comm`)
sets `sym->seg = 5` (0x001680).


## 5. The object file

Established entirely from `assemble()` (0x00390A). Every scalar except
the code image passes through a byte swapper first, so the file is not
in the 68000's own order.

> **Self-correction.** My first reading called 0x005C2E "the 32-bit
> reverse" and the file "little-endian". Simulating its four
> instructions — `swap / ror.w #8 / swap / rol.w #8` — shows it swaps
> the bytes *within each 16-bit half* and leaves the halves in place:
> `swabl(0xAABBCCDD) == 0xBBAADDCC`. The halves are never exchanged.

So, all **[V]**:

| Width | Written as | Example |
|---|---|---|
| 16-bit field | little-endian | 0xAABB → `BB AA` |
| 32-bit field | each half little-endian, **high half first** | 0xAABBCCDD → `BB AA DD CC` |
| the code image | big-endian, i.e. correct 68000 | 0xAABBCCDD → `AA BB CC DD` |

The 32-bit layout is neither big- nor little-endian; it is what a
16-bit-word machine produces. The code image escapes it because
`codeword()` and `codelong()` write the swapped bytes back out of
order, undoing the swap — `codelong` writes indices 1, 0, 3, 2 of the
swapped long at 0x003FE6/0x003FF6/0x004004/0x004014, while `rellong`
writes 0, 1, 2, 3 at 0x00410E onwards. That is the whole difference
between the two, and it is deliberate: instructions must be readable
by a 68000, everything else must be readable by a linker written for
Mark Williams' 16-bit products. It is the same provenance the
`"8087 item"` diagnostic points at.

### Header — 48 bytes at BSS 0x007F98, written last at file offset 0

| Offset | Size | Value | Confidence |
|---|---|---|---|
| +0x00 | word | 0x0107 | [V] literal |
| +0x02 | word | 0x0010 | [V] literal |
| +0x04 | word | 0x000A | [V] literal |
| +0x06 | word | 0x0030 = the header's own length | [V] |
| +0x08 | long[10] | see below | [V] |

The ten longs are written at indices 0, 3, 4, 5, 7, 8, 9 and left zero
at 1, 2 and 6 — nothing anywhere in TEXT writes 0x007FA4, 0x007FA8 or
0x007FB8 **[V]** (grep of the whole disassembly).

| Index | Written with |
|---|---|
| 0 | length of area 0 + area 1 |
| 3 | length of area 2 (+ area 3 if `vflags1 & 0x01`) |
| 4 | length of area 4 (+ area 3 if not) |
| 5 | length of area 5 — bss |
| 7 | 22 × the number of symbols emitted |
| 8 | total relocation bytes |
| 9 | 0 |

The obvious reading — magic / flags / machine / header length, then a
size per segment code, then symbol-table size, relocation size and an
entry point — fits, and 0x0107 is the familiar UNIX `OMAGIC`.

> **The holes are explained, and the field names are now [S] not [I].**
> Reading AS.PRG and LD.PRG — the writer's two readers — gives:
> `long size[9]` followed by `long entry`. Indices **1, 2 and 6 are not
> holes**: they are segments that exist in the format but that *cc2 never
> emits*, so cc2 leaves them zero. AS reads them as `.prvi`, `.bssi` and
> `.symt`; LD as PRVI, BSSI and DEBUG.
>
> **The two readings agree on 1 and 2 and disagree on 6.** That disagreement
> is recorded, not resolved — neither reading has been rechecked against the
> other, and index 6 is zero in every cc2-produced object, so nothing in this
> tree can settle it.
>
> **SUPERSEDED by §31 (fourth pass).** LD.PRG carries a nine-entry
> `char *[]` at DATA 0x005F84, one name per size long: SHRI PRVI BSSI
> SHRD PRVD BSSD DEBUG SYM REL. AS.PRG's eight directives at DATA
> 0x0065D3 are `.shri .prvi .bssi .shrd .prvd .bssd .strn .symt`, but
> AS assigns them **segment numbers**, not header positions — and
> `.strn` shares segment 4 with `.prvd` while `.symt` is segment 6. So
> **index 6 is `.symt` (= LD's DEBUG), and `.strn` is index 4** (see "index 6
> is settled" below for the `symout()` proof — do NOT pair `.strn` with 6).
> Both put the symbol table at 7, and so does cc2.
>
> Also from LD: the word at +0x04 (0x000A) is the **machine number**, 10 =
> 68000, one of a 12-machine table of which five are implemented; and the
> word at +0x02 is a flags word whose 0x10 marks 32-bit.

### File layout **[V]**

```
0x0000  header (48 bytes)
0x0030  segment images, in area order, each at area[i].a_off
        symbol table, 22 bytes per symbol
        relocation records
```

### Symbol record — 22 bytes **[V]**

| Offset | Size | Content |
|---|---|---|
| +0x00 | 16 | the name, NUL padded, silently truncated at 16 |
| +0x10 | word | type = 0x10 \| (relocatable ? segcode[seg] : 0x0A) |
| +0x12 | long | value, with the segment base already folded in |

A symbol is emitted only if `flags & 0x01` (global) or `flags & 0x04`
(defined in a segment). Its index in this table is written back into
`sym->+0x0A` and is what the relocation records reference. A
non-relocatable symbol with an odd value is rounded up first
(0x003B0E).

### Relocation record — 5 or 7 bytes **[V]**

```
    byte  type            -- relbyte (0x004022), NOT a word
    long  address being patched (segment base included)
    word  symbol index    -- only when the class nibble is 7 (external)
```

> **Correction.** This section previously said "6 or 8 bytes" with a `word`
> type, and `cc2.c` called `relword()` for it. That was wrong. Both emit
> sites (0x003D3C, 0x003D90) call **0x004022**, which does `move.b d0,(a0)`
> and advances the output pointer by 1 — it is `relbyte`. `relword`
> (0x00405C) has exactly **one** caller in CC2.PRG: the symbol index.
> The error was caught by the reader side, three times independently:
> LD.PRG parses 5/7-byte records and its size adjustment at 0x001DC0 only
> balances at that width; AS.PRG agrees; and DB.PRG supplies the decisive
> **numeric** check — reading the records as 6/8 bytes yields 78 bytes of
> relocation where the object's own header declares 68, and produces
> nonsensical patch addresses. At 5/7 it comes out exact.
>
> The whole format was then verified end-to-end against a real shipped object,
> `disk1/CRTS0.O`: 48 + 272 + 0 + 0 + 6 + 0 = 326 = the symbol-table offset;
> 220 / 22 = 10 symbols; + 68 = 614 = the file's exact length; and the names
> read out as `main_ errno_ _stksize_ … _start_`.
>
> A one-byte type is also what the bit layout wants — nothing above 0x40 is
> ever set, so the whole type fits in a byte with room to spare.

The type byte is assembled as:

| Bits | Meaning | Confidence |
|---|---|---|
| 0x20 / 0x40 | the item is a word / a long (neither = a byte) | [V] |
| 0x10 | set when the item was pc-relative | [V] |
| low nibble | the **relocation class** — see below | [V] |

The class is the low **nibble** (0x0F), not the low 3 bits as this file
once claimed; LD.PRG switches on all four bits.

| Class | Meaning |
|---|---|
| 0..6 | `segcode[sym->seg]` — a reference into that segment |
| 7 | external; a 2-byte symbol index follows the address |
| 9 | ABSOLUTE |

That last row closes the "do not guess" note that used to stand here. The
uncovered case — an item needing relocation but carrying no symbol — emits
`size | 0x19`, and 0x19 is simply **0x10 (pc-relative) | 0x09 (ABSOLUTE)**.
It is not three mystery bits; it is one flag and one class, and it reads
correctly only once you know the class is a nibble.

### Item stream — the temp file **[V]**

Read by `assemble()`'s main loop at 0x003BA2, one type byte at a time.

| Type byte | Meaning |
|---|---|
| 0x00 | end of stream (written by `endgen()`) |
| 0x01 | segment change; one byte of segment number follows |
| 0x05, 0x06, 0x07 | fatal `"large item"` |
| any of 0xE0 | fatal `"8087 item"` |
| low 3 bits = 2 | one signed byte of data |
| low 3 bits = 3 | one big-endian signed word of data |
| otherwise | one big-endian long of data |
| \| 0x08 | pc-relative: subtract the address of the next item |
| \| 0x10 | a four-byte value follows: a **pointer** to the symbol |
| \| 0x18 (either bit) | a relocation record is required |

The 0x10 case is worth dwelling on. What the stream carries is not a
symbol *index* but a raw pointer into the process's own symbol table,
written by pass one and dereferenced by pass two. **The temp file is
only ever meaningful to the process that wrote it.** That, plus the
symbol table living in memory across both passes, is why the "dump"
variant has to echo symbol-defining records separately — see
CORRECTION 2 in `cc2.c`.


## 6. The area table — BSS 0x007E84

* **Entry size** 12 bytes. **Entries** 11, not 6.
* The count comes from `layout()` at 0x001B38 / 0x001BA2 / 0x001C48,
  each of which copies `area[i].a_len` for `i` in 0..10 into the
  11-long array at 0x007F0C. 0x007E84 + 12×11 = 0x007F0C exactly, so
  the two arrays abut and 11 is right. **[V]**
* `assemble()` only ever walks entries 0..5 (`cmpa.l #$7ec0 / bhi`), so
  only six reach the object file. What areas 6..10 are for is **not
  established**.

| Offset | Meaning |
|---|---|
| +0x00 | location counter / final length of the segment |
| +0x04 | virtual base address, assigned in `assemble()` phase 1 |
| +0x08 | offset of the segment's image in the object file (not set for area 5) |


## 7. Jump tables

`jumptables.txt` lists eight. There is a **ninth**, which the
`jumptabs` scan missed because its dispatch does not use the
`adda.l/movea.l/jmp` idiom — it loads the entry address and branches to
a *shared* `jmp` at 0x001E52.

```
table @0x00700C   24 entries
  dispatch at 0x0021EE   index = optab[op].class - 1   (classes 1..24)
  bound      cmpi.w #$17 at 0x0021E2 after subq.w #$1
```

| class | handler | | class | handler |
|---|---|---|---|---|
| 1 | 0x002222 | | 13 | 0x002706 |
| 2 | 0x00232C | | 14 | 0x002724 |
| 3 | 0x0022F4 | | 15 | 0x00273A |
| 4 | 0x0023CA | | 16 | 0x002762 |
| 5 | 0x00245E | | 17 | 0x0027C2 |
| 6 | 0x002498 | | 18 | 0x0025E6 |
| 7 | 0x0024BC | | 19 | 0x002838 |
| 8 | 0x002838 | | 20 | 0x002212 |
| 9 | 0x002586 | | 21 | 0x002202 |
| 10 | 0x00263A | | 22 | 0x0021F8 |
| 11 | 0x002658 | | 23 | 0x0021F8 |
| 12 | 0x0026C0 | | 24 | 0x0021F8 |

With this one included the tables tile DATA from 0x006ECC to 0x0070C4
with no gaps: 22, 29, 29, **24**, 22 entries × 4 bytes = 88 + 116 + 116
+ 96 + 88 = 504 = 0x0070C4 − 0x006ECC. That is the arithmetic check the
original eight-table list could not make.

Class 8 and class 19 share 0x002838, which is also the fall-through
target for an out-of-range class — the `"cannot assemble %d"` site is
at 0x00283C, four bytes in.


## 8. The variant bytes — a corrected and extended map

`setvariant()` (0x004714) fills six bytes, 0x7D44..0x7D49, from pairs
of hex digits in `argv[1]`. The map below comes from grepping every
`move.b $7d4X.l, d0` in TEXT and reading the mask that follows — 28
sites, all of them. **[V]** for each row.

| Byte | Bit | Digits | Effect | Read at |
|---|---|---|---|---|
| 0x7D44 | — | 0–1 | **no reader anywhere in TEXT** | — |
| 0x7D45 | 0x04 | 2–3 | report the optimiser counters | 0x001388 |
| 0x7D45 | 0x10 | 2–3 | call 0x000648, which is an empty stub | 0x001776 |
| 0x7D45 | 0x40 | 2–3 | **NEW** — suppresses something in the diagnostic printer at 0x0045A0 | 0x0045B0 |
| 0x7D46 | 0x01 | 4–5 | **NEW** — puts area 3 with area 2 instead of with area 4, and sets `segcode[3]` to 3 instead of 4 | 0x00391A, 0x0039BC, 0x0039D2 |
| 0x7D46 | 0x02 | 4–5 | **dump mode**, see below | 15 sites |
| 0x7D46 | 0x80 | 4–5 | **NEW** — gates two arms of the function epilogue emitter at 0x002F0A and 0x002FF0 | 0x002F12, 0x002FF8 |
| 0x7D47 | 0x04 | 6–7 | skip cross jump and common sequence | 0x00178A |
| 0x7D48 | 0x01 | 8–9 | **NEW** — gates two arms of the function prologue emitter, one of which emits the literal word 0x4A6F | 0x002ECE, 0x002FB0 |
| 0x7D49 | — | 10–11 | **no reader anywhere in TEXT** | — |

Three new bits, and two bytes that are parsed but never consulted.

### Correction: 0x7D46 & 0x02 is not "one pass"

`cc2.c` above named it `F_ONEPASS` on the strength of `main()` alone,
where it does look like one. Reading the other fifteen sites shows what
it actually selects:

* `endgen()` writes the item stream's terminating 0 byte only when the
  bit is **clear** (0x0038FA);
* every symbol-defining arm of `generate()` echoes its record to the
  output only when the bit is **set** (0x0015B6, 0x001624, 0x0016A2,
  0x001706, 0x001808);
* `layout()` calls the record *writer* at 0x000650 instead of the
  instruction *encoder* at 0x001E2E when the bit is **set** (0x001BDA,
  and again at 0x001C7A).

So with the bit clear cc2 runs its normal two-pass flow and produces an
object file. With it set cc2 stops after pass one and writes back a
*record* stream — cc1's own input vocabulary, with symbol definitions
echoed and instructions re-serialised — and **produces no object file
at all**. It is a round-trip/dump mode. Useful for inspecting what the
optimiser decided; useless for building.

### Unchanged and still true

`setvariant` writes exactly 0x7D44..0x7D49. `0x7D4A` (segment number),
`0x7D4C` (the change flag) and `0x7D4E` (the location counter) are
runtime state and are not settable. Confirmed again here: `assemble()`
clears 0x7D4A and 0x7D4E at 0x003B96/0x003B9C and drives them from the
item stream.


## What is not decoded

| Address | Size | Known |
|---|---|---|
| 0x007A32 | ? | longs, indexed by `lsl.l #$2` at 0x0063FC — inside libc (`ctime`/`localtime` region, near the `-1.1.4:...` timezone string) |
| 0x007B20 | ? | bytes, read at 0x006BC0 and 0x006CF0 — libc |
| 0x007F0C | 44 | BSS, 11 longs: `layout()`'s saved segment lengths [V] |
| 0x007D52 | 256 | BSS, the 64-bucket symbol hash [V], hash function not read |
| 0x007B3A | 256 | BSS, the 64-bucket label cache, one entry deep [V] |
| optab flag bits 0x02/0x08/0x10 | | never read by cc2 |
| optab classes 0x14–0x18 | | the five pseudo-ops; only 0x15's role is known |
| relocation type bits 0x08 and 0x01 | | seen only in the constant 0x19 |
| areas 6–10 | 60 | allocated and copied, never emitted |


---

# Third pass — new tables, and four corrections

Appended, not merged. Everything below was read at the addresses given.
Function count at the end of this pass: **96 of the 115 call targets
below the libc boundary have real bodies in `cc2.c`** (38 before).


## 9. The diagnostic conversion table — DATA 0x007124  **[V]**

`diag()` (0x0045A0) is cc2's own printf. It does not use the library's.

* **Entry size** 6 bytes: a key *word* and a handler *long*.
* **Entries** 4, plus one trailing long.
* **Index** a linear search, `movea.l #$7124,a0 / move.w #$3,d1 /
  cmp.w (a0)+,d0 / dbeq d1,…` at 0x004664–0x004674, over the character
  that follows a `%`.
* **Count** from the `moveq #$3,d1`, and confirmed by the contents.

| Offset | Key | Handler | Conversion |
|---|---|---|---|
| 0x007124 | `'d'` | 0x00467E | one **word** from the arg list, printed `%d` |
| 0x00712A | `'p'` | 0x0046AA | one **long**, printed `%lx` |
| 0x007130 | `'s'` | 0x004696 | one **long**, printed `%s` |
| 0x007136 | `'d'` | 0x004642 | *(duplicate key — unreachable)* |
| 0x00713C | — | 0x004642 | the **default**, reached when `dbeq` exhausts |

The fourth entry's key is a second `'d'`, which can never match because
the first entry already caught it. Its purpose is to make the fifth
long land where the exhausted loop's `movea.l (a0),a0` reads. So the
default handler at 0x004642 prints the character literally and consumes
**no argument**.

**Consequence, and it is not cosmetic.** The encoder's `"reach,
disp=%D"` (referenced at 0x00200A) uses an upper-case `D`, which is not
in the table. cc2 prints the letter `D` and never prints the
displacement. Any expectation that this diagnostic tells you how far
out of range a branch was is wrong.

`aerr()` (0x0028B2) is the exception in the other direction: it prints
through the *library's* `fprintf` at 0x004AEA, so its `" value=%D"`
does reach MWC's own doprnt, which does understand `%D`.


## 10. The tcpy sub-type table — DATA 0x0070D4, index expression found

`jumptables.txt` lists this 20-entry table with "index = value, 20-way"
and no further detail. The consumer is now read: it is `tcpy()`
(0x0043E6), the dump variant's debug-record copier, and the index is
the **sub-record type byte** read at 0x00443E. **[V]**

| Sub-type | Handler | Effect |
|---|---|---|
| 0–11 | 0x004498 | stop |
| 12–17 | 0x00443E | read another (sub-type, count) pair |
| 18 | 0x004466 | `count`+1 nested records, read recursively |
| 19 | 0x00447C | one NUL-terminated string |
| ≥ 20 | 0x004488 | fatal `"bad type in tcpy: %d"` |

The fatal prints the **count**, not the out-of-range sub-type
(0x004488 pushes `d7`). What the record types *mean* is still not
established and is not guessed at.


## 11. CORRECTION — the symbol table is ONE table, and `struct sym`
## was wrong in two places

`glookup` (0x000110) and `llookup` (0x00021C) index **the same
64-bucket table at 0x00007D52**. They are told apart by flag bit
**0x02**, which `glookup` skips over (0x000140) and `llookup` requires
(0x000248). The two hash functions differ:

* a global hashes **the sum of its name's bytes**, masked to 6 bits
  (0x0002FA) — so anagrams collide, which is fine for a hint;
* a local hashes **its label number**, `lab & 0x3f` (0x000228).

`cc2.c`'s `struct sym` had `SF_LOCAL` at 0x08 (it had been marked
**[S]**, i.e. guessed) and a 16-byte fixed name field. Both are wrong:

| Was | Is | Evidence |
|---|---|---|
| `SF_LOCAL 0x08` | **0x02** | set 0x0002CC, tested 0x000248 / 0x000140 / 0x002958. No bit 0x08 is read anywhere in TEXT. |
| `s_fill[4]`, name at +0x10 | fill is **2 bytes**, name at **+0x0E** | `clr.w $c(a5)` 0x0001F0; `pea.l $e(a5)` 0x000146, 0x000200, 0x002972 |
| fixed 16-byte name | **variable length** | `glookup` allocates `strlen(name)+15` (0x00019A `addi.w #$f,d0`); `llookup` allocates exactly **14** — a local-label entry has **no name field at all** |

So the header is 14 bytes and 16 is only the width of the name in the
*object file's* symbol record, which `symname()` pads to.

A new entry gets **segment 6**, one past the five real segments — that
is how "undefined" is spelled.

### And `assemble()`'s symbol filter is inverted in `cc2.c`

Transcribed as `if (!(flags & GLOBAL) && !(flags & RELOC)) continue;`.
The code at 0x003AA2–0x003AB8 is

```
    if (flags & 0x01) goto emit;     0x003AAC bne
    if (flags & 0x04) goto next;     0x003AB8 bne -> 0x003B58
    goto emit;
```

i.e. **`if (!(flags & GLOBAL) && (flags & RELOC)) continue;`** — skip
what is defined here and not global. What is emitted is every global
plus every undefined name. **MWC 1.0.4 object files carry no local
labels and no statics in their symbol table.** It is also what keeps
`symname()` in bounds: a local entry has no name to copy.


## 12. New BSS objects

| Address | Size | What | Confidence |
|---|---|---|---|
| 0x000081D8 | 2 | **the label-number counter**, not a limit. `main()` seeds it to 20000 and `newlabel()` (0x004376) is `return ++codelimit;`. This is where `tail-merging.md`'s `L2xxxx` labels come from. | [V] |
| 0x00007F56 | 64 | **`dnhash[16]`** — line-number records, keyed by `(node >> 4) & 0xf` (0x0034DE). Before `attachlines()` runs, everything lives in bucket 0 as a plain list. | [V] |
| 0x00007E56 | 4 | the node currently being built; `addline()` reads it. | [V] |
| 0x00007F96 | 2 | the debug-record ordinal, incremented by every `emitpseudo()` call and used as the "line number". | [V] |
| 0x00007F3E | 2 | **frame size**, from record opcode 10. | [V] |
| 0x00007F40 | 2 | **register mask**, from record opcode 10, ANDed with 0x3CFC. | [V] |
| 0x00007CC2 | 2 | named `flags13` in `cc2.c`; it is **the current source line number**. `tcpy()` stores the first word of a type-0x1D/0x1E debug record into it (0x004412), and `diag()` prints it as `"%d: "` (0x0045C0). | [V] |

### The 0x3CFC mask is the calling convention

`readframe()` (0x0005FE) reads a frame size and a register mask, masks
the mask with **0x3CFC**, and adds 4 to the frame size per surviving
bit. 0x3CFC is bits 2–7 and 10–13, i.e. **d2–d7 and a2–a5**. That is
MWC 1.0.4's callee-saved set on the 68000: a3 *is* saved, a6 and a7
are the frame and stack pointers, and d0/d1/a0/a1 are scratch. **[V]**


## 13. The item stream, from the producing end

`cc2-tables.md` decoded the item type byte by reading `assemble()`,
which *consumes* it. The eight producers are now read and they agree
exactly. All **[V]**:

| Address | Emits | loc += |
|---|---|---|
| 0x0035D2 | `1`, seg byte | 0 |
| 0x0035F2 | `2`, byte | 1 |
| 0x003618 | `3`, word | 2 |
| 0x00363E | `4`, long | 4 |
| 0x003664 | `2 \| 0x10? \| 0x08?`, byte, symbol ptr | 1 |
| 0x0036B8 | `3 \| …`, word, symbol ptr | 2 |
| 0x00370C | `4 \| …`, long, symbol ptr | 4 |

`0x10` is set when a symbol pointer is present, `0x08` when the
reference is pc-relative — the producing half of the rule read out of
`assemble()`.

### The "large item" producers exist, and nothing calls them

Immediately after them, at **0x003760, 0x003774, 0x003788, 0x0037A2
and 0x0037BC**, are five functions that appear in no `funcmap.txt` row
because no `bsr`/`jsr` in TEXT reaches them:

```
    f3760(v)  { putbyte(v); }
    f3774(v)  { putword(v); }
    f3788()   { tempbyte(5); loc += 2; }
    f37A2()   { tempbyte(6); loc += 2; }
    f37BC(v)  { tempbyte(7); templong(v); loc += 2; }
```

Item types **5, 6 and 7** are precisely the three that `assemble()`
rejects with `fatal("large item")`. So the producers of the item types
this build refuses to consume are compiled in and unreachable, and they
advance the location counter by 2 regardless of how much data they
write — a 16-bit machine's idea of an item.

This is **direct evidence** for what the `"8087 item"` string and the
half-swapped longs only suggested: the 68000 back end is one target of a
tree whose other target is 8086, and the 8086 emitters survived the port
as dead code. Four more uncalled functions were found the same way:
`emitlong` (0x002D10), `emitlines` (0x003564), `newinsn` (0x001AF6),
and `error`/`warning`/`strict` (0x004508 / 0x00452C / 0x00454E).


## 14. CORRECTION to §8 — nothing changes in the bit map, but
## 0x7D44 and 0x7D49 are confirmed parsed

`setvariant()` (0x004714) is now transcribed. Two hex digits per byte,
high nibble first, six bytes. The digit conversion is `c - '0'`, then a
further `- 7` if that is ≥ 10, then a range check against 16. So
**upper case only** — a lower-case letter lands at 42 and fails the
second check, which **aborts the whole parse silently**, as does any
character below `'0'`. Nibbles are ORed in, never assigned; the bytes
start at zero because they are BSS. The map in §8 is unchanged and
0x7D44 / 0x7D49 still have no reader anywhere in TEXT. **[V]**


## What is still not decoded

Unchanged from §"What is not decoded" above, minus:

* ~~`0x007D52` hash function not read~~ — read: sum of name bytes & 0x3f
  for globals, `lab & 0x3f` for locals.
* ~~the 20-entry table at 0x0070D4, "index = value"~~ — index is
  `tcpy()`'s sub-record type.

Still open, and now with better context:

* **optab classes 0x14–0x18**, the five pseudo-ops. `putrecord()` shows
  that opcode **0x76** (class 0x17) is the `lptr` record — it writes one
  back as `putinsn1(0x76, 0x4039, label)`, matching `readinsn()`'s
  class-0x17 special case. The other four are still unknown.
* **optab flag bits 0x02/0x08/0x10** — still never read by cc2.
* **relocation type bits 0x08 and 0x01** in the constant 0x19.
* **areas 6–10.**
* ~~**Opcodes 0x7A and above.**~~ **CLOSED in §32 (fourth pass):**
  `op + 0x23` is the `.s` form of the same branch, condition unchanged
  (cc3's itab names 87–97 and 122–132 identically, 35 apart), and
  `putrecord()`'s long-branch arm is therefore a bug in the dump mode.
  0x85/0x86/0x87/0x88 are link/movem.l/rts/unlk. Original text kept
  below for the reasoning it records.

* **Opcodes 0x7A and above.** `putrecord()` writes branch opcodes as
  `n_op + 0x23`, which for the branch block 0x57–0x61 gives 0x7A–0x84 —
  past optab's last entry, 0x79. The dump stream therefore uses a larger
  opcode space than cc2's own table. The natural reading is "the 8-bit
  form of the same branch", but `putrecord`'s long-branch arm emits the
  *same* opcode expression where a *reversed* condition is required, and
  0x23 is not the reversal (`revcc` is `0xB7 - cc`). See the OPEN
  QUESTION note in `cc2.c`; reading `encode()`'s type-11 arm at
  0x001F3E would settle it. Do not assume either reading.

---

# Fourth pass — TEXT 0x000110 to 0x001200

Sections are numbered **LOW-n** rather than continuing the 1..14 sequence,
because two other ranges of TEXT were being transcribed at the same time and
a plain number could collide. Everything here was read from the
disassembly, or computed from `data.bin`, at the addresses given.


## LOW-1. The `putrecord` node dispatch — DATA 0x006ECC **[V]**

This is the first of the tables §7 counts in its tiling check (`22, 29, 29,
24, 22`), listed here entry by entry because `putrecord()` is now
transcribed and the mapping is what proves node type == record opcode for
the writing direction as well as the reading one.

* **Entry size** 4 bytes (a TEXT address). **Entries** 22.
* **Index expression**, read at 0x00065C–0x000676:

  ```
  d0 = node->n_type;  d0 -= 2;
  if ((unsigned short)d0 > 0x15) goto default;      /* 0x000662 bhi */
  jmp *(long *)(0x006ECC + 4 * d0);
  ```

  so the index is `n_type - 2` and the domain is node types **2..23**.
* **Count** established three ways, which all agree: the `cmpi.w #$15`
  bound at 0x000662 gives 22 slots; the tiling in §7 gives 22; and the
  region 0x006ECC..0x006F23 is 88 bytes = 22 × 4. Note this is a **dense**
  jump table, not the sparse `dbeq` idiom, so the "overcounts by exactly
  one" rule in the brief does not apply here.

| type | arm | what it writes |
|---|---|---|
| 2 | 0x0006BA | `tempbyte(type); tempword(n_attr)` — a label definition |
| 3 | 0x0007B6 | (default: nothing) |
| 4 | 0x0007B6 | — |
| 5 | 0x0007B6 | — |
| 6 | 0x0006BA | shares the type-2 arm — `space n` |
| 7 | 0x0007B6 | — |
| 8 | 0x0007B6 | — |
| 9 | 0x00067C | `putinsn1(0x76, 0x4039, n_attr)` — the lptr, as a `.long` |
| 10 | 0x0007B6 | — |
| 11 | 0x0006D2 | the branch arm, expanded to the relaxed width |
| 12 | 0x00076E | `tempbyte(12); tempbyte(opcode); operands` |
| 13 | 0x0006BA | shares the type-2 arm |
| 14..19 | 0x0007B6 | — |
| 20 | 0x0006A4 | `tempbyte(20); tempbyte(0)` — align, operand forced to 0 |
| 21, 22 | 0x0007B6 | — |
| 23 | 0x000694 | `setsegment(n_attr)` |

Eight of the twenty-two slots are live. Types 3, 4, 5, 7, 10 exist in the
record vocabulary but never become nodes (`readnode()` consumes 1, 10 and
27 without producing one), so their slots can only ever be reached through
a corrupt node.

**Orphan code found here.** 0x000678 is four bytes, `bra.w $7B6`, and no
table slot names it; the range check at 0x000662 branches to 0x0007B6
directly. It is a `default:` arm the code generator emitted and the table
never used.


## LOW-2. optab's flags byte is decoded, and `opcode-space.md` labels
## its columns wrongly **[V]** for the layout, **[S]** for the meaning

§1 records the entry layout correctly — byte +0 is the **operand count**,
byte +1 is the **flags** — and notes that only bit 0x01 of the flags is
ever read by cc2, with the other bits' distribution left as an unexplained
correlation.

Two things to add.

**(a) `../opcode-space.md` has the two bytes swapped in its prose.** That
file describes cc2's entry as `B flags, B pad, >H insn, >H class`, and its
per-opcode table has a "cc2 flags" column whose values are 0x01 and 0x02.
Those values are the byte at **+0**, i.e. the operand count: every
one-operand instruction shows 0x01 and every two-operand instruction shows
0x02. The byte that file calls a pad, at **+1**, is the real flags byte and
is not tabulated there at all. `readinsn()` settles it — 0x000596 reads
`(a4)` (byte +0) to size the node and to bound the operand loop, and
0x00052A reads `$1(a4)` (byte +1) and tests bit 0x01. Nothing else about
that document's table is affected: the mnemonics, instruction words and
classes are all correct.

**(b) The flags byte is a size field plus two markers.** Computed over all
122 entries:

| value | indices | reading |
|---|---|---|
| 0x00 | every `.w` form, plus 7/19/31/36/37/38/40 (the seven holes, all-zero entries) | word |
| 0x08 | 1, 4, 10, 13, 16, 22, 25, 28, 34, 43, 46, 49, 52, 55, 58, 61, 64, 67, 70, 73, and 76, 79, 82, 85 | **byte** |
| 0x10 | 2, 5, 8, 11, 14, 17, 20, 23, 26, 29, 32, 35, 44, 47, 50, 53, 56, 59, 62, 65, 68, 71, 74 | **long** |
| 0x01 | 87..97 and 120, 121 | operand is a **local label** (the eleven branches and the two `dbcc`s) |
| 0x02 | 115..119 | the five **data directives** `.byte .word .long .long .long` |

Measured against cc3's independently-derived naming, over all 122 entries:

| claim | result |
|---|---|
| every `*.b` mnemonic carries 0x08 | **24 of 24 — perfect** |
| every `*.l` mnemonic carries 0x10 | **23 of 29** |
| flag set on a name that is neither `.b` nor `.l` | **none** |

> **Correction to this section's own figure.** It said "no exceptions in
> either direction ... 47 entries out of 47". The 47 is 24 + 23, i.e. the
> matches only — the six non-matches were left out of the denominator. It is
> **47 of 53**. The six `*.l` mnemonics that do *not* carry 0x10 are
> `movea.l` (41), `neg.l` (77), `not.l` (80), `clr.l` (83), `tst.l` (86) and
> `ext.l` (112). The paragraph below names four of them, as "the one
> inconsistency" in the one-operand block; `movea.l` and `ext.l` are outside
> that block and were missed.

So the two bits are not equally well established:

* **0x08 = byte** is as strong as this method gets short of a read: 24 of 24,
  no false positives. **[S]**, and confidently so.
* **0x10 = long** holds for every `.l` in the rewriteable arithmetic families
  (add/sub/cmp/move/logic/shift) and fails for six entries with no evident
  common property — note that `adda.l`, `suba.l` and `cmpa.l` all carry it
  while `movea.l` does not, so "the `-A` variants lack it" is not the rule
  either. **[I]**.

And the reason neither can be promoted further: **cc2 never reads either
bit.**

> The flags byte has **exactly one** read site in the whole binary —
> `0x00052A`, `move.b $1(a4),d0 / ext.w d0 / andi.w #$1,d0` — so **only bit
> 0x01 is ever tested**, and it means "the operand is a local label".
> Bits 0x02, 0x08 and 0x10 are read nowhere.
>
> An earlier draft of this paragraph said "only 0x01 and 0x02 are tested
> anywhere". That was wrong, and it was wrong in a specific way worth naming:
> the table above lists 0x02 against "the five data directives", which is a
> statement about *where the bit is set in the data*, not about anything cc2
> does with it. A correlation table was read as a list of reads. The passage
> in § 1 above, which has said all along that 0x02/0x08/0x10 are never read,
> was right.

So all three meanings are inferred purely from correlation with cc3's
independently-derived names — 0x08 with `.b` (24/24), 0x10 with `.l` (23/29),
0x02 with the five data directives at 115..119 (5/5, and set nowhere else) —
and AS.PRG, the obvious other consumer, has no counterpart to any of them.
**Do not use 0x10 to decide an operand size; use cc3's mnemonic, which is
unambiguous.**

The one inconsistency, and it is in the data rather than in the reading:
the **one-operand** block 75..86 (`neg not clr tst`, each in w/b/l) sets
0x08 on its four `.b` entries but leaves its four `.l` entries at 0x00,
where the two-operand blocks set 0x10. §1's parenthesis "0x10, but only in
the two-operand groups" is exactly right and now has a name: the `.l` bit
is simply missing from four entries. Harmless, because cc2 never reads it
— which is presumably why nobody noticed.

**Do not** read this as vindicating the withdrawn "another tool consumes
these bits" hypothesis in §1. The bits are still read by nothing in cc2 and
nothing in AS.PRG. All that is established is what they *mean*, not who
wants them.


## LOW-3. The branch block, and the `+ 0x23` extension **[V]**

`revcc()`'s domain (§3) and `optab`'s flag 0x01 agree on the same eleven
opcodes, and `../opcode-space.md` names them from cc3's table:

| op | mnemonic | word | reverse (§3) |
|---|---|---|---|
| 0x57 | beq | 0x6700 | 0x60 bne |
| 0x58 | bge | 0x6C00 | 0x5F blt |
| 0x59 | bgt | 0x6E00 | 0x5C ble |
| 0x5A | bhi | 0x6200 | 0x5E bls |
| 0x5B | bhs (bcc) | 0x6400 | 0x5D blo |
| 0x5C | ble | 0x6F00 | 0x59 bgt |
| 0x5D | blo (bcs) | 0x6500 | 0x5B bhs |
| 0x5E | bls | 0x6300 | 0x5A bhi |
| 0x5F | blt | 0x6D00 | 0x58 bge |
| 0x60 | bne | 0x6600 | 0x57 beq |
| 0x61 | bra | 0x6000 | *none* |

§3 spells 0x5B/0x5D as BCC/BCS and cc3 spells them bhs/blo; they are the
same two conditions and the same encodings (0x6400, 0x6500), so this is a
spelling difference and not a disagreement.

**The check worth having:** the reversal table is a perfect involution over
exactly the pairs those mnemonics require — eq/ne, ge/lt, gt/le, hi/ls,
hs/lo. cc3's naming and cc2's reversal table were derived independently and
they agree, which is stronger evidence for the branch names than either
alone.

**`op + 0x23`.** `putrecord()` writes branches with `op + 0x23` (0x000712,
0x000766), giving 0x7A..0x84 — past optab's last entry, 0x79. §"What is
still not decoded" in the third pass left open what those opcodes are.
They are cc3's indices **122..132**, which are

    beq.s bge.s bgt.s bhi.s bhs.s ble.s blo.s bls.s blt.s bne.s bra.s

in that order. 87 + 35 = 122 and 97 + 35 = 132, condition for condition, so
`op + 0x23` is the **short form of the same branch, plainly ordered, with
no reversal**. The dump stream therefore uses cc3's full 137-opcode space,
not cc2's 122 — which is consistent with it being a stream for a human or
for cc3 to read, and not one cc2 can read back (see the third pass's note
that record opcode 26 is not in `generate()`'s vocabulary either).

The consequence for `cc2.c` is recorded there as FINDING L1: the width-2
arm of `putrecord()` emits the **un-reversed** condition around its `jmp`,
where `encode()` at 0x00206E–0x00207C reverses by `word ^= 0x0100` and sets
an 8-bit displacement of 6. The dump mode's long-branch expansion is wrong;
the object path's is right.


## LOW-4. The instruction list's head — a refinement, not a correction

`cc2.c` names 0x00007E52 `nodehead` and 0x00007E56 `curnode`, "the node
being built". Both are right, and they are the same object: 0x7E52 is a
`struct node` sentinel, so 0x7E56 is its **`n_prev`**, i.e. the list tail.
`prologue()` sets both halves to `&nodehead` (0x0018F2, 0x0018FC) to make
an empty circular list, and appends by writing `n->n_next = &nodehead;
n->n_prev = tail; tail->n_next = n; tail = n` (0x001956–0x00196C). Since
nodes are appended, the tail *is* the node most recently built, which is
why `addline()` reading 0x7E56 as "the current node" works. **[V]**

Two facts about the sentinel that the low range depends on:

* **The list is circular**, and every walk in 0x000110–0x001200 terminates
  by comparing against the literal 0x00007E52 rather than against NULL.
* **The sentinel's `n_type` (0x00007E5A) is never written.** No instruction
  anywhere in TEXT stores to it, and it is BSS, so it is permanently 0 —
  a type that no arm of any dispatch table accepts. `setup3()`'s inner scan
  at 0x000830 has no sentinel test and relies on finding a second segment
  node; with an unterminated segment excursion it wraps the whole circular
  list and stops on the opening node again. It terminates, but it is
  plainly not the intent, and it says cc1 is trusted to close every
  excursion. **[V]**


---

# Fourth pass, TEXT 0x003000–0x00484E — new tables and four corrections

Sections are numbered from 30 to leave room for the concurrent passes
over 0x000110–0x001200 and 0x001200–0x003000.

## 30. The item-size dispatch table — DATA 0x0070C4  **[V]**

The table between §7's five jump tables and §10's `tcpy` table.
`jumptables.txt` finds it but records only "index = value"; this is its
consumer and its index expression.

* **Entry size** 4 bytes (a code address). **Entries** 4.
* **Dispatch site** 0x003CB2 in `assemble()`, the ordinary
  `adda.l #$70c4,a0 / movea.l (a0),a0 / jmp (a0)` idiom.
* **Index expression** `size - 1`, where `size` is 1, 2 or 4 — set at
  0x003C44 / 0x003C5C / 0x003C66 from the item type's low three bits.
  0x003CA6 does the `subq.w #1`.
* **Count, two ways.** The bound is `cmpi.w #$3 / bhi` at 0x003CA8, so
  the code permits 0..3. Tiling agrees: the next table (§10) starts at
  0x0070D4 and `(0x70D4 − 0x70C4) / 4 = 4`. Both give 4, so this is one
  of the rare tables where the `cmpi` bound is not an over-count.

| Index | size | Handler | What it does |
|---|---|---|---|
| 0 | 1 | 0x003CBE | `rtype = 0x00; codebyte(value)` |
| 1 | 2 | 0x003CD0 | `rtype = 0x20; codeword(value)` |
| 2 | 3 | 0x003CF2 | **unreachable** — falls straight out of the switch |
| 3 | 4 | 0x003CE2 | `rtype = 0x40; codelong(value)` |

Slot 2 exists only because `size` is used as the index and 3 is a legal
value of the *expression* but never of the *variable*. It is a genuine
dead arm, not a hole.

### Consequence for §"The tables tile DATA contiguously"

With this one in hand the run extends past where §7 stopped:

| Region | Bytes | Content |
|---|---|---|
| 0x006ECC–0x0070C3 | 504 | five jump tables, 22+29+29+24+22 longs |
| **0x0070C4–0x0070D3** | **16** | **item-size dispatch, 4 longs** |
| 0x0070D4–0x007123 | 80 | `tcpy` sub-type dispatch, 20 longs |
| 0x007124–0x00713B | 24 | diagnostic conversions, 4 × 6 |
| 0x00713C | | the string `"{NULL}"` |

So DATA 0x006ECC–0x00713B is 624 bytes of table with **no gap and no
slack**, ending exactly where the string pool resumes. That is a
complete tiling of the low table region and it independently confirms
every count in it.


## 31. CORRECTION to §5 — the nine header slots have names, and
## index 6 is settled

§5 records "AS reads them as `.prvi`, `.bssi` and `.symt`; LD as PRVI,
BSSI and DEBUG … the two readings disagree on 6 … nothing in this tree
can settle it." The disagreement is an off-by-one in that survey, and
LD.PRG settles it outright.

**LD.PRG carries a `char *[]` with exactly one name per size long, at
DATA 0x005F84.** **[V]**

* **Entry size** 4. **Entries** 9, plus a NULL terminator at 0x005FA8.
* **Count** by the reliable method: the pool the pointers reference
  starts at 0x005FAC, and `(0x5FAC − 0x5F84) / 4 = 10` slots, of which
  the tenth is the NUL long. Nine names, nine size longs.

| Index | LD name | AS segment (a_seg) | Written by cc2 with |
|---|---|---|---|
| 0 | `SHRI` | `.shri` (seg 0) | area 0 + area 1 |
| 1 | `PRVI` | `.prvi` (seg 1) | *never* |
| 2 | `BSSI` | `.bssi` (seg 2) | *never* |
| 3 | `SHRD` | `.shrd` (seg 3) | area 2 (+ area 3 if `vflags1 & 0x01`) |
| 4 | `PRVD` | `.prvd` **and `.strn`** (both seg 4) | area 4 (+ area 3 if not) |
| 5 | `BSSD` | `.bssd` (seg 5) | area 5 — bss |
| 6 | `DEBUG` | **`.symt`** (seg 6) | *never* |
| 7 | `SYM` | *(none — auto)* | 22 × number of symbols |
| 8 | `REL` | *(none — auto)* | total relocation bytes |

**Correction, from AS's `symout()` (0x0037EA) [V].** An earlier version of
this table paired index 6 with `.strn` and index 7 with `.symt`, by lining
AS's eight directive strings up positionally against LD's nine names. That is
wrong — it is the very off-by-one this file warns about. `symout()` fills
`h_seglen[i]` with the summed length of every area whose **`a_seg == i`**, and
`initsegs()` (0x002054) assigns the segment numbers directly:

* **`.strn` is segment 4**, sharing it with `.prvd` — so **strings land in
  index 4 (PRVD)**, not index 6. There is no separate string slot.
* **`.symt` is segment 6** — so AS's `.symt` section is exactly **index 6**,
  the slot LD names `DEBUG`. `.symt`/DEBUG is a symbol-or-debug section, empty
  in cc2 output, sitting between BSSD and the symbol table.
* **Index 7 (`SYM`) has no directive.** It is the object symbol table, which
  `symout()` writes automatically (`h_seglen[7] = symbytes`, overwriting the
  empty seg-7 loop value), and index 8 (`REL`) likewise for the relocation
  size. cc2 agrees, writing `22 × nsyms` into 7 (0x003A4C/0x003B4E) and the
  relocation total into 8 (0x003B7A/0x00420C).

**So index 6's name is settled three ways, and it is not the string table.**
LD's `segname[6]` is `"DEBUG"` (0x005F84); AS emits into it with the `.symt`
directive (segment 6); and DB counts `h.size[6]` among the in-file sections it
adds to reach the symbol table (`symtab_off = objbase + hdrsize + … +
h.size[6]`, 0x004D48). All three place a real segment there, between BSSD (5)
and SYM (7). `.strn` — the strings — is index 4.

**`.prvd` confirmed as index 4 from a real object.** `disk2/CRTS0.S`
declares `errno_` and `environ_` under `.prvd`; in `disk1/CRTS0.O`
those two symbols carry type 0x14 (= 0x10 | segment 4) and the only
non-zero segment sizes are index 0 (0x110, `.text`) and index 4 (6).
**[V]**

### File order

cc2 assigns file offsets in **area** order 0,1,2,3,4, skipping area 5,
starting at 0x30 (0x003932 onwards). Mapping through `segcode` that is
header-index order 0, 3, 4 — so the images appear in the file in
ascending header index, and the two bss segments and the three
unemitted ones contribute nothing. `CRTS0.O` tiles exactly:
`0x30 + 0x110 + 0 + 6 = 0x146` = symbol table offset, `+ 0xDC` = 0x222
= relocation offset, `+ 0x44` = 614 = the file's length.


## 32. The record stream's opcode space is 0..136, not 0..121

§"What is still not decoded" lists "Opcodes 0x7A and above" as open,
with two competing readings of `putrecord()`'s `n_op + 0x23`. Closed,
using `../opcode-space.md` (CC3.PRG's `itab[137]`, an independent
binary over the same numbering) and two emitters in CC2.PRG. **[V]**

| Range | cc3 names them | cc2's optab | Why cc2 has no entry |
|---|---|---|---|
| 0–121 | as optab does | 122 entries | — |
| 122–132 (0x7A–0x84) | `beq.s … bra.s`, 11 of them | absent | cc2 chooses branch widths itself, in `relax()` |
| 133 (0x85) | `link` | absent | synthesised from the frame record |
| 134 (0x86) | `movem.l` | absent | ditto |
| 135 (0x87) | `rts` | absent | ditto |
| 136 (0x88) | `unlk` | absent | ditto |

**`op + 0x23` is the short form of the same branch, condition
unchanged.** 122 − 87 = 35 = 0x23, and cc2's branch block 87–97
(`beq bge bgt bhi bhs ble blo bls blt bne bra`, §1) and cc3's 122–132
are the same eleven names in the same order. Reading (b) — "0x23 is a
reversal" — is dead.

**Four of the five are confirmed from CC2.PRG alone**, because each
emitter writes the extended opcode on the dump path and the literal
68000 instruction word on the object path, in the same `if`:

| Extended opcode | Emitted at | Paired 68000 word |
|---|---|---|
| 0x85 `link` | 0x002EB4 `putinsn2(0x85, 0x0E, …)` | 0x4E56 at 0x002F8A |
| 0x86 `movem.l` (save) | 0x002EFE | 0x48D7 at 0x002FD6 |
| 0x86 `movem.l` (restore) | 0x0030F2 | 0x4CEE at 0x003134 |
| 0x87 `rts` | 0x003120, `tempbyte(12); tempbyte(0x87)` | 0x4E75 at 0x00316C |
| 0x88 `unlk` | 0x003108 `putinsn1(0x88, 0x0E)` | 0x4E5E at 0x003160 |

`movem.l` uses one opcode for both directions and the **operand order**
says which: `(immediate mask, (a7))` saves, `(d16(a6), immediate mask)`
restores.

### And the dump mode's long-branch expansion is a bug

Now that the ordering is known, `putrecord()`'s width-2 arm (0x000704)
reads as `bcc.s over; jmp target; over:` with the **unreversed**
condition, which branches over the `jmp` exactly when the branch should
be taken. `relax()` sizes that expansion at 8 bytes, i.e. `b!cc.s` plus
`jmp`, so the reversal is required and is missing; `revcc()` (0x0007C0)
has exactly one caller in the binary and it is not this one. The bug
only affects the dump variant, which produces no object file at all.


## 33. CORRECTION to §10 — the record header, not the sub-type table

The sub-type table itself is right. What was wrong is the *header* of
the record that precedes it, in `cc2.c`'s `tcpy()`: types 0x1F–0x25
carry one more word than the transcription consumed.

```
    004402  if (type <  0x1D) goto name
    00440A  if (type >= 0x1F) goto 441a
    004412  flags13 = word                   /* 0x1D, 0x1E only */
            goto name
    00441A  if (type <  0x26) goto 442e
    004422  copybyte(); copybyte()           /* 0x26 and up */
    00442E  copyword()                       /* EVERY type >= 0x1F */
```

Confirmed independently by `dumprecord()` (0x0037E2), the non-dump
reader of the same records, whose header code at 0x0037F4–0x00380C has
the same shape. **[V]**

`dumprecord()` also disagrees with `tcpy()` about sub-type **20**:
`tcpy()` reads its count word and then falls into
`fatal("bad type in tcpy: %d")` because its table stops at 19, while
`dumprecord()` treats 20 as a payload-free continue and reads no count
word. So a debug record containing sub-type 20 is stepped over
correctly on the object path and is fatal in dump mode. Both readings
are **[V]**; which one matches what CC1 emits is not established.


## 34. The function frame — who emits it, and when

Not a table, but it belongs with §12's `framesize`/`framemask`.

* **0x002E90 is the PROLOGUE emitter and 0x0030C4 the EPILOGUE
  emitter.** `cc2.c` called 0x002E90 "the function epilogue emitter";
  it emits `link a6,#-framesize` / optional stack probe /
  `movem.l <mask>,(a7)` and runs *before* `layout()` (scheduler slot
  0x0017AA). 0x0030C4 emits `movem.l -framesize(a6),<mask>` /
  `unlk a6` / `rts` and runs *after* it (slot 0x0017B6). **[V]**
* **Neither is ever part of the instruction list.** Both emit through
  `putword()` and `putinsn1/2()` straight into the item stream, never
  through `encode()` and never as a node. The peephole passes cannot
  see them, `relax()` cannot size them, and no branch can target
  anything inside them. This is why record opcode 10 produces no node.
  **[V]**
* **The save area is at the bottom of the frame.** `movem.l <mask>,(a7)`
  right after the `link` and `movem.l -framesize(a6),<mask>` in the
  epilogue address the same bytes, which confirms `readframe()`'s
  arithmetic (§"The 0x3CFC mask is the calling convention"):
  `framesize` already includes 4 bytes per saved register. **[V]**
* **Variant bit 0x7D48 & 0x01 is a STACK PROBE.** §8 records it as
  "gates two arms of the function prologue emitter, one of which emits
  the literal word 0x4A6F". 0x4A6F is `tst.w d16(a7)` and the
  displacement is 0x80, and the dump-path twin is
  `putinsn1(0x54, 0x102F, 0x80)` — optab index 84 is `tst`, mode 0x102F
  is `d16(a7)`. So the bit adds a read 128 bytes below the new stack
  pointer to every function prologue: MWC's stack-overflow check, off
  by default. **[V]**

## 35. Two small things about `diag()` and record opcode 24

* `diag()`'s `"In %s: "` argument is 0x007892, which is written once,
  at 0x0011E8, with the constant `"cc2"`. So the prefix is literally
  `In cc2: ` and cc2 emits no bare program-name prefix at all. The
  sample line in `cc2.c` CORRECTION 4 is corrected accordingly. **[V]**
* Record opcode 24 reads a name into 0x007C82 (0x0015A4). 0x007C82 has
  exactly two references in the whole of TEXT — the `getname()` that
  fills it and the `tempname()` that echoes it in dump mode. **Nothing
  reads it.** cc2 is told the name of the function it is compiling,
  stores it, and never uses it; the one place that obviously wanted it,
  `"In %s: "`, prints `progname` instead. **[V]**


## What is still not decoded, after the fourth pass

Removed from the previous list:

* ~~"the two readings disagree on index 6 … nothing in this tree can
  settle it"~~ — settled, §31.
* ~~"Opcodes 0x7A and above … do not assume either reading"~~ — settled,
  §32.
* ~~"relocation type bits 0x08 and 0x01 in the constant 0x19"~~ — this
  entry was already superseded by §5's own text: 0x19 is
  0x10 (pc-relative) | 0x09 (ABSOLUTE), and the no-symbol relocation
  path is reachable only when the item was pc-relative
  (`type & 0x18` set with `type & 0x10` clear forces `type & 0x08`),
  which is why the 0x10 bit is ORed in unconditionally at 0x003D36.

Still open in this range:

* **Header indices 1, 2 and 6.** cc2 never writes them, so no cc2
  reading can say more than §31 does.
* **What the debug record types mean.** `tcpy()` and `dumprecord()`
  both parse them; neither interprets them. Types 0x1D/0x1E carry a
  source line in their first word and that is all that is established.
* **`dumprecord()`'s first argument.** It is a nesting depth,
  incremented around a type-18 group and never read. Whatever printed
  it is not in this build.
* **optab classes 0x14, 0x16, 0x18** — 0x15 is `.word` and 0x17 is
  `lptr`; the other three pseudo-op classes are still unknown.


---

# Fifth pass, TEXT 0x001200–0x003000 — the encoder

`encode()` (0x001E2E) is now transcribed in full in `cc2.c`, together
with its six shared instruction-word emitters, the function-body reader
at 0x0018EA and the prologue emitter at 0x002E90. Sections are numbered
**ENC-n** so they cannot collide with the concurrent LOW-n and 3x work.

Two of this pass's conclusions were reached independently by the work on
the neighbouring ranges and are recorded there too — §LOW-3/§32 on
`op + 0x23`, §LOW-4 on 0x00007E56, §34 on the frame. **They agree in
every particular**, which is worth more than either alone; the notes
below say where and add only what the encoder's own code contributes.


## ENC-1. The node-type dispatch — DATA 0x00706C  **[V]**

* **Entry size** 4 bytes (a code address). **Entries** 22.
* **Index** `node->n_type - 2`, computed at 0x001E3A/0x001E3E.
* **Bound** `cmpi.w #$15 / bhi` at 0x001E40, i.e. 0 ≤ index ≤ 21, so the
  node-type space is **2..23**. Out of range falls to 0x0028A8, which is
  the function's own `rts` — an unknown node type is silently ignored.
* **Dispatch** `lsl.w #2 / adda.l #$706c / movea.l (a0),a0 / jmp (a0)`
  at 0x001E48–0x001E54. The class table (ENC-2) reuses this `jmp` by
  branching to 0x001E52, which is why `jumptabs` missed it.

| type | handler | what it is |
|---|---|---|
| 2 | 0x0020AE | a label — assigns `s_seg`/`s_value` |
| 3, 4, 5 | 0x0028A8 | *(return)* |
| 6 | 0x001EB0 | reserve n bytes |
| 7, 8 | 0x0028A8 | *(return)* |
| 9 | 0x0020EE | `lptr` — one relocatable long |
| 10 | 0x0028A8 | *(return)* |
| 11 | 0x001F3E | a branch |
| 12 | 0x002166 | an ordinary instruction |
| 13 | 0x00214E | the debug ordinal |
| 14–19 | 0x0028A8 | *(return)* |
| 20 | 0x001EFE | align |
| 21, 22 | 0x0028A8 | *(return)* |
| 23 | 0x001E5A | segment change |

Nine live arms out of 22. Type 7 (end of function at top level) and
type 8 (end of function body) reach the encoder as nodes and do nothing,
which is how they survive `layout()`'s walk.


## ENC-2. The class dispatch — DATA 0x00700C, now with meanings  **[V]**

§7 listed this table's 24 handler addresses. What each one does is now
read. Entry size 4, entries 24, index `optab[op].t_class - 1`, bound
`subq.w #$1 / cmpi.w #$17 / bhi` at 0x0021E0–0x0021E6 — an **unsigned**
compare, so class 0 (an optab hole, ENC-3) wraps to 0xFFFF and fails.

| class | handler | opcodes | what it encodes |
|---|---|---|---|
| 1 | 0x002222 | add sub | `Dn,ea` or `ea,Dn`; rewrites to class 2 or 3 |
| 2 | 0x00232C | addi subi cmpi | `#imm,ea`; rewrites to class 4 or 3 |
| 3 | 0x0022F4 | adda suba cmpa movea | `ea,An` |
| 4 | 0x0023CA | addq subq | `#1..8,ea` |
| 5 | 0x00245E | and or | as class 1, no `An` form |
| 6 | 0x002498 | andi ori eori | `#imm,ea` |
| 7 | 0x0024BC | lsl asr lsr roxl roxr | register/immediate/memory forms |
| 8 | 0x002838 | beq…bra bsr | **error** — see below |
| 9 | 0x002586 | bchg bclr bset btst | `#n,ea` or `Dn,ea` |
| 10 | 0x00263A | neg not clr tst | one data-alterable ea |
| 11 | 0x002658 | cmp | `ea,Dn`; rewrites to class 3 or 2 |
| 12 | 0x0026C0 | eor | `Dn,ea`; rewrites to class 6 |
| 13 | 0x002706 | ext swap | `Dn` only, register in bits 2–0 |
| 14 | 0x002724 | jmp jsr pea | control ea |
| 15 | 0x00273A | lea | control ea → `An` |
| 16 | 0x002762 | move | two eas; rewrites to class 3 |
| 17 | 0x0027C2 | moveq | `#-128..127,Dn` |
| 18 | 0x0025E6 | divs divu muls mulu | data ea → `Dn` |
| 19 | 0x002838 | dbeq dbra | **error** — see below |
| 20 | 0x002212 | `.byte` | `emitbyteop(op0, 0)` |
| 21 | 0x002202 | `.word` | `emitwordop(op0, 0)` |
| 22, 23, 24 | 0x0021F8 | `.long` ×3 | `emitlongop(op0, 0)` |

**Classes 8 and 19 are deliberately unimplemented.** They share the
`fatal("cannot assemble %d")` arm at 0x002838, which is also the
out-of-range default. A branch can never reach them: `optab`'s TF_LABEL
bit makes `readinsn()` build an **NT_JUMP** node instead of an
instruction node, and type 11 handles it. So class 8/19 fires only if a
tag-12 record carries a branch opcode with ordinary operands — i.e. only
on a malformed stream.

### This closes "optab classes 0x14, 0x16, 0x18"

The fourth pass's still-open list says 0x15 is `.word`, 0x17 is `lptr`
and "the other three pseudo-op classes are still unknown". All five are
now read out of the encoder, and they are exactly the data directives
`opcode-space.md` names:

| class | opcode | cc3 name | bytes emitted |
|---|---|---|---|
| 20 (0x14) | 0x73 | `.byte` | 1 |
| 21 (0x15) | 0x74 | `.word` | 2 |
| 22 (0x16) | 0x75 | `.long` | 4 |
| 23 (0x17) | 0x76 | `.long` | 4 |
| 24 (0x18) | 0x77 | `.long` | 4 |

Three `.long` classes because the *reader* distinguishes them even
though the *emitter* does not: `readinsn()` special-cases class 0x17
into an NT_LPTR node (0x0004D2), which `delabel()` and `deadcode()`
then treat as a jump-table entry. Classes 22 and 24 make ordinary
instruction nodes. So the difference between the three is entirely in
what the optimiser is allowed to do with them, not in what comes out.
**[V]** for the emitted widths, **[S]** for that reading of why.


## ENC-3. The `+3` / `+6` opcode rewrite — the real shape of optab

Not a table but the rule that gives the table its shape, and the single
most useful thing in this pass. **[V]**

`encode()`'s instruction path begins at 0x002176 and two of its exits go
*backwards*: `addq.w #$3,$a(a5)` at 0x00222A and `addq.w #$6,$a(a5)` at
0x00224E, each followed by a jump to 0x002176. They **mutate the node's
opcode** and re-run the whole lookup — optab entry, instruction word,
operand modes, class, dispatch.

| rewrite | trigger | example |
|---|---|---|
| **+3** | the source operand is immediate (ea 0x3C) | `add #x,ea` → `addi`, `and` → `andi`, `cmp` → `cmpi`, `eor` → `eori` |
| **+6** from a register class | the destination is an address register | `add ea,An` → `adda`, `cmp` → `cmpa`, `move` → `movea` |
| **+6** from an `-I` class | the constant is 1..8 | `addi #4,ea` → `addq`, `subi` → `subq` |
| **+3** from an `-I` class | the destination is an address register | `addi #x,An` → `adda` |

Two guards keep the arithmetic inside the families that have the forms:
`op < 0x2A` (below `and`) gates every `-A` rewrite, and `op < 0x18`
(below `cmp`) gates the quick rewrite, because there is no `cmpq`.

**Consequences.**

* cc1 never has to choose between `add`, `addi`, `adda` and `addq`. It
  emits `add` with whatever operands it has and cc2 walks the opcode
  space to the encodable form. That is why the tag-12 record needs no
  size or form field beyond the mode word.
* The rewrite is written back into the node, so it survives from
  sizing sweep 0 into emitting sweep 1 and the two sweeps cannot
  disagree about the instruction's length.
* Under the dump variant `putrecord()` writes the **rewritten** opcode,
  because `layout()` runs the encoder on sweep 0 before the record
  writer on sweep 1 (0x001B72 then 0x001BEA). A dump therefore shows
  `addq` where the input said `add`.

### The seven holes are the rewrite's landing pads

`../opcode-space.md` observes that cc2's `optab` and cc3's `itab` have
holes at exactly 7, 19, 31, 36, 37, 38 and 40, and treats the
coincidence as proof of a shared numbering. It is that, and it is also
completely explained:

| hole | reached by | the form that does not exist |
|---|---|---|
| 7 | `add.b`(1) + 6 | `adda.b` |
| 19 | `sub.b`(13) + 6 | `suba.b` |
| 31 | `cmp.b`(25) + 6 | `cmpa.b` |
| 36 | `move`(33) + 3 | a `-I` form of MOVE |
| 37 | `move.b`(34) + 3 | ditto |
| 38 | `move.l`(35) + 3 | ditto |
| 40 | `move.b`(34) + 6 | `movea.b` |

Landing on a hole reads six zero bytes: instruction word 0, class 0.
Class 0 fails the unsigned dispatch bound and raises
`fatal("cannot assemble %d")` with the *rewritten* opcode number. So the
holes are not vestigial — they are the arithmetic's error arm, and the
diagnostic reports an opcode that never existed in the input.
**[V]** for the arithmetic and the contents; **[S]** for "the holes were
placed for this reason", which is an interpretation of a layout.


## ENC-4. `eatab` — every use site, and what it confirms  **[V]**

§2 derived the bit meanings by inverting the table against the 68000's
addressing-mode categories and marked them **[S]**. All fifteen read
sites are now read, and every one uses its bit for exactly the category
§2 assigned. The evidence is now much stronger than an inversion, so the
names below are **[S] promoted**: still an interpretation, but one that
holds at fifteen independent sites.

| Bit | §2 category | Where the encoder tests it, and for what |
|---|---|---|
| 0x01 | data register direct | class 1/5/11 "is the destination `Dn`", class 7 "is the shift count a register", class 12/13/17/18 "must be `Dn`" |
| 0x02 | address register direct | the `+6` trigger in classes 1, 2, 11, 16; the `An` requirement in classes 3 and 15; the "no `.b` with `An`" veto in classes 1, 4, 11 |
| 0x10 | data | class 5 "the source may be any data ea", class 18 "divisor must be data" |
| 0x20 | alterable | class 4's destination |
| 0x40 | control | classes 14 and 15 — `jmp`, `jsr`, `pea`, `lea` |
| 0x80 | data alterable | classes 2, 6, 9, 10, 12, 16 destinations |

Bits **0x04** (postincrement) and **0x08** (predecrement) are **never
tested by the encoder** — nor anywhere else in TEXT. They are set
correctly in the table and no code reads them, which is the same shape
as `optab`'s unread flag bits.

The encoder never *converts* an addressing mode. It only tests whether
one is legal and ORs its six bits into the instruction word. All the
choosing was done by cc1's `addrmode()`.


## ENC-5. `encode()`'s stack frame  **[V]**

Recorded because the function is 2692 bytes and anyone re-reading it
will need this. `link a6,#$ffce` reserves 0x32 bytes; `a5` is the node
throughout and is saved at −0x32.

| Offset | Width | What |
|---|---|---|
| −0x04 | long | a branch's displacement; **−0x02 is its low word**, read directly |
| −0x08 | long | `opdisp()`'s result; **−0x06 is its low word** |
| −0x0A | word | the instruction word being built |
| −0x0E | long | `&optab[op]` |
| −0x10 | word | the opcode, re-read after every rewrite |
| −0x12 | word | operand 0's ea (`mode & 0x3F`) |
| −0x14 | word | operand 1's ea |
| −0x18 | long | `&operand[0]`, i.e. node + 0x1E |
| −0x1C | long | `&operand[1]`, i.e. node + 0x28 |
| −0x20 | long | the node's symbol |
| −0x22 | word | the optab class |
| −0x2C | 10 | a synthesised `struct operand` — mode, sym at −0x2A, **disp at −0x26** |
| −0x2E | word | the byte count for the `space` and `align` arms |

The two "low word of a long" slots are worth noticing: MWC's compiler
stores a `long` and then reads its low half as a `short` by addressing
`base + 2` directly, with no instruction in between. Anyone reading a
frame map from a listing will otherwise invent two variables that do not
exist.


## ENC-6. New static objects

| Address | Size | What | Confidence |
|---|---|---|---|
| DATA 0x0077EA | 4 | `struct sym *lcountsym`, a **static in DATA initialised to 0** — cached `glookup("lcount", 0)` result, written once at 0x003018 | [V] |
| BSS 0x00007F42 | 10 | a static `struct operand` for `lcount`: mode 0x8039 (OM_SYMBOL \| abs.l) at 0x00301E, symbol at 0x003026 | [V] |

`"lcount"` appears **twice** in DATA, at 0x0077F2 and 0x0077F9, because
the dump path hands the name to `wrflatop()` and the object path hands
it to `glookup()`; two occurrences of the same literal in the source.
0x0077EE..0x0077F1 is four more zero bytes with no reader found.


## ENC-7. Two defects the encoder's transcription turned up

Both are recorded in `cc2.c` as FINDING E2 and FINDING E4. Neither
affects an ordinary compile.

* **The long-branch expansion emits an uninitialised displacement.**
  The synthesised operand at −0x2C(a6) is shared by the type-9 and
  type-11 arms. Type 9 sets all three fields (`clr.l -$26(a6)` at
  0x002146); type 11 sets mode and symbol only (0x002084, 0x00208A) and
  falls into the shared `emitlongop()` tail at 0x00209C. `emitlongop`
  reads +0x06 unconditionally, so the `jmp` of a branch that `relax()`
  widened to width 2 is patched to *(stale stack word) + label*. Fires
  only on a branch out of range by more than 32K or across segments.
  **[V]** for the missing clear; **[S]** for what the slot then holds.
* **`finish()`'s two profiling calls pass 6 bytes to a 10-byte
  function.** 0x00370C is `putlongrel(sym, value, pcrel)`; the calls at
  0x003096 and 0x0030B2 push `(struct operand *, int)` — `emitlongop`'s
  signature — and pop 6. The symbol pointer written into the item
  stream is then the address of a stack frame. Both are inside the
  `vflags1 & 0x80` arm, an undocumented variant bit whose dump-mode twin
  (0x002F32–0x002F84) is correct. **[V]** for the byte counts;
  **[S]** for "it is a bug".


## ENC-8. What `finish()`'s profiling arm actually plants  **[V]**

§34 documents 0x002E90 as the prologue emitter and the stack probe. The
third part of it, gated by `vflags1 & 0x80`, is a **profiling hook** that
nothing else in the binary mentions:

```
    setsegment(5);                  /* bss                       */
    s = llookup(newlabel(), 1);     /* a fresh local label, here */
    space(12);                      /* a 12-byte counter block   */
    setsegment(0);
    putword(0x207C);  <long L>      /* movea.l #L,a0             */
    putword(0x4EB9);  <long lcount> /* jsr lcount                */
```

So every function compiled with that bit gets twelve bytes of bss and a
call to an external `lcount` with the block's address in `a0`. No
`lcount` exists in the libraries in this tree, so this is most likely
Mark Williams' own profiling build rather than a shipped feature —
the same kind of survival as the 8086 item emitters (§13). **[S]** for
that reading; **[V]** for every instruction above.


## What is still not decoded, after the fifth pass

Removed from the previous list:

* ~~**optab classes 0x14, 0x16, 0x18**~~ — all five pseudo-op classes
  are read, ENC-2.

**Resolved — decoded meaning, confirmed never read (vestigial table
structure):**

* **`optab` flag bits 0x02 / 0x08 / 0x10.** The encoder reads only the
  operand count (high byte) and `TF_LABEL` (0x01). The three unread bits are
  a size/kind classification: 0x02 = the five data directives, 0x08 = the
  `.b` (byte) form (24/24), 0x10 = the `.l` (long) two-operand form (23 of 24,
  `movea.l` the lone exception — § 1). Decisive read-site check: the only
  optab-flags read is 0x00052A (bit 0x01); the `andi.w #$10` sites in TEXT
  read `vflags2` and `eatab`, never optab.
* **eatab bits 0x04 and 0x08.** 0x04 = `(An)+` postincrement (the eight
  modes 0x18–0x1F), 0x08 = `-(An)` predecrement (0x20–0x27) — § 2 / ENC-4.
  Confirmed never tested: every eatab read in TEXT uses only 0x01, 0x02,
  0x10, 0x20, 0x40 or 0x80 (the six category bits); 0x04/0x08 are read
  nowhere. Inherited from the standard 68000 EA classification (the same one
  `as` uses to assemble those modes), unused by cc2.

**Resolved — the fourteen dead encode-dispatch slots are provably
unreachable (2026-09-09).** The earlier "only 7 and 8 are known to occur"
conflated record *tags* with *node types*. cc1's entire output tag
vocabulary is **{0, 2, 6, 7, 8, 10, 12, 20, 23, 27}** (measured: every
`putbyte()` in `cc1.c`), and cc2 consumes them as follows:

* Node types that reach the 22-slot encode dispatch — **2, 6, 9, 11, 12, 13,
  20, 23** (the eight live arms) — are the ones `readnode()` builds onto the
  list from body records.
* **Tags 7 (prolog), 8 (epilog), 10 (frame), 27 (debug) are control, not
  nodes:** `generate()` case 7 runs the back end, the type-8 record is
  `prologue()`'s body-end marker (consumed at 0x001A5A, never dispatched),
  tag 10 folds into `framemask`, tag 27 is a debug record. And tags 2/6/20/23
  at top level are processed *inline* by `generate()` (`setsegment`, `space`,
  `align`), building no node.
* **Node types 3, 4, 5, 7, 8, 10, 14–19, 21, 22 therefore never occur:**
  3/4/5/7/10 are consumed without a node, 8 is a transient marker, and
  14–19/21/22 are not in cc1's vocabulary at all. Bounded by that fixed
  ten-tag vocabulary, no cc1 output can reach those slots. Decided from the
  code, not occurrence-unknown.

Still genuinely open in 0x001200–0x003000:

* **Areas 6–10** — unchanged (occurrence-unknown: the header slots exist and
  cc2 never writes them, but no shipped input exercises them either).
